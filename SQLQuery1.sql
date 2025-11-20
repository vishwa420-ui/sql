---> 1.load all sheets
select * from orders
select * from people_Info
select * from [returns]
select * from product_info

---> 2.remove duplicates

SELECT 
    [Order ID], 
    [Order Date], 
    [Customer ID],
    COUNT(*) AS DuplicateCount
FROM Orders
GROUP BY 
    [Order ID], 
    [Order Date], 
    [Customer ID]
HAVING COUNT(*) > 1;

---->3. Check for missing values in each sheet.


SELECT
    SUM(CASE WHEN [Row ID] IS NULL THEN 1 ELSE 0 END) AS Missing_RowID,
    SUM(CASE WHEN [Order ID] IS NULL THEN 1 ELSE 0 END) AS Missing_OrderID,
    SUM(CASE WHEN [Order Date] IS NULL THEN 1 ELSE 0 END) AS Missing_OrderDate,
    SUM(CASE WHEN [Ship Date] IS NULL THEN 1 ELSE 0 END) AS Missing_ShipDate,
    SUM(CASE WHEN [Ship Mode] IS NULL THEN 1 ELSE 0 END) AS Missing_ShipMode,
    SUM(CASE WHEN [Customer ID] IS NULL THEN 1 ELSE 0 END) AS Missing_CustomerID,
    SUM(CASE WHEN [Customer Name] IS NULL THEN 1 ELSE 0 END) AS Missing_CustomerName,
    SUM(CASE WHEN [Segment] IS NULL THEN 1 ELSE 0 END) AS Missing_Segment,
    SUM(CASE WHEN [Country] IS NULL THEN 1 ELSE 0 END) AS Missing_Country,
    SUM(CASE WHEN [City] IS NULL THEN 1 ELSE 0 END) AS Missing_City,
    SUM(CASE WHEN [State] IS NULL THEN 1 ELSE 0 END) AS Missing_State,
    SUM(CASE WHEN [Postal Code] IS NULL THEN 1 ELSE 0 END) AS Missing_PostalCode,
    SUM(CASE WHEN [Region] IS NULL THEN 1 ELSE 0 END) AS Missing_Region,
    SUM(CASE WHEN [Product ID] IS NULL THEN 1 ELSE 0 END) AS Missing_ProductID,
    SUM(CASE WHEN [Sales] IS NULL THEN 1 ELSE 0 END) AS Missing_Sales,
    SUM(CASE WHEN [Quantity] IS NULL THEN 1 ELSE 0 END) AS Missing_Quantity,
    SUM(CASE WHEN [Discount] IS NULL THEN 1 ELSE 0 END) AS Missing_Discount,
    SUM(CASE WHEN [Profit] IS NULL THEN 1 ELSE 0 END) AS Missing_Profit
FROM Orders;


---> 4.

SELECT 
    CONVERT(varchar(10), [Order Date], 111) AS OrderDate_Formatted,
    CONVERT(varchar(10), [Ship Date], 111) AS ShipDate_Formatted
FROM Orders;

--->5. Create a column to calculate Shipping Days (Ship Date – Order Date).

SELECT 
    [Ship Date] - [Order Date] AS [Shipping Date]
FROM Orders;

---> 6. Find total sales, total profit, and total quantity overall.

SELECT
    SUM(CAST(Sales AS FLOAT)) AS Total_Sales,
    SUM(CAST(Profit AS FLOAT)) AS Total_Profit,
    SUM(CAST(Quantity AS INT)) AS Total_Quantity
FROM Orders;

--->7.Calculate average discount and average profit margin.
SELECT
    AVG(CAST(Discount AS FLOAT)) AS Average_Discount,
    AVG(CAST(Profit AS FLOAT)) AS Average_Profit
FROM Orders;

--->8. Create a Pivot Table showing Sales & Profit by Region.

SELECT 
    Region,
    SUM(CAST(Sales AS FLOAT)) AS Total_Sales,
    SUM(CAST(Profit AS FLOAT)) AS Total_Profit
FROM Orders
GROUP BY Region;
--->

SELECT 
    p.Category,
    p.[Sub-Category] ,
    SUM(CAST(o.Sales AS FLOAT)) AS Total_Sales
FROM Orders o
INNER JOIN Product_Info p
    ON o.[Product ID] = p.[Product ID]
GROUP BY 
    p.Category,
    p.[Sub-Category]
ORDER BY 
    p.Category,
    p.[Sub-Category];


--->10. Identify the Top 10 customers by Sales.


SELECT TOP 10 
    [Customer Name],
    SUM(CAST(Sales AS FLOAT)) AS Total_Sales
FROM Orders
GROUP BY [Customer Name]
ORDER BY Total_Sales DESC;

--->11. Find the % of returned orders using the Returns sheet.

SELECT 
    (CAST(COUNT(r.[Order ID]) AS FLOAT) / CAST(COUNT(o.[Order ID]) AS FLOAT)) * 100 
        AS Return_Percentage
FROM Orders o
LEFT JOIN Returns r
    ON o.[Order ID] = r.[Order ID];

--->12. Merge Orders with Product_info ? analyze Sales by Category.

SELECT 
    p.Category,
    SUM(CAST(o.Sales AS FLOAT)) AS Total_Sales
FROM Orders o
INNER JOIN [product_info] p
    ON o.[Product ID] = p.[Product ID]

GROUP BY 
    p.Category
ORDER BY 
    Total_Sales DESC;

--->13. profit per orders
SELECT 
    [Order ID],
    SUM(CAST(Profit AS FLOAT)) AS Profit_Per_Order
FROM Orders
GROUP BY [Order ID];
--->13. most profitable orders
SELECT TOP 1
    [Order ID],
    SUM(CAST(Profit AS FLOAT)) AS Profit_Per_Order
FROM Orders
GROUP BY [Order ID]
ORDER BY Profit_Per_Order DESC;

--->16. Segment customers based on total sales into Gold, Silver, Bronze.

SELECT 
    Segment,
    SUM(CAST(Sales AS FLOAT)) AS Total_Sales,
    CASE
        WHEN SUM(CAST(Sales AS FLOAT)) >= 5000 THEN 'Gold'
        WHEN SUM(CAST(Sales AS FLOAT)) BETWEEN 2000 AND 4999 THEN 'Silver'
        ELSE 'Bronze'
    END AS Sales_Segment
FROM orders 
GROUP BY Segment
ORDER BY Total_Sales DESC;

