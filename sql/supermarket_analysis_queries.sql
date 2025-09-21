-- Supermarket Sales Analysis SQL Queries


-- Total Revenue & Profit by Category
SELECT CategoryName,
       ROUND(SUM(TotalRevenue), 2) AS TotalRevenue,
       ROUND(SUM(TotalProfit), 2) AS TotalProfit
FROM supermarket_sales
GROUP BY CategoryName
ORDER BY TotalRevenue DESC;


-- Monthly Revenue Trend
SELECT strftime('%Y-%m', DateTime) AS Month,
       ROUND(SUM(TotalRevenue), 2) AS MonthlyRevenue
FROM supermarket_sales
GROUP BY Month
ORDER BY Month;


-- Top 10 Items by Revenue
SELECT ItemName,
       ROUND(SUM(TotalRevenue), 2) AS Revenue
FROM supermarket_sales
GROUP BY ItemName
ORDER BY Revenue DESC
LIMIT 10;


-- Sale vs Return Count
SELECT SaleOrReturn,
       COUNT(*) AS Transactions,
       ROUND(SUM(TotalRevenue), 2) AS Revenue
FROM supermarket_sales
GROUP BY SaleOrReturn;

