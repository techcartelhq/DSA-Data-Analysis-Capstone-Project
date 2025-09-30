-- ==============================
-- KMS SQL Case Study Solutions
-- ==============================

-- Question 1: Which product category had the highest sales?
SELECT [Product Category], 
       SUM(Sales) AS Total_Sales
FROM [KMS_Data]
GROUP BY [Product Category]
ORDER BY Total_Sales DESC;

-- Question 2: What are the Top 3 and Bottom 3 regions in terms of sales?
-- Top 3 Regions
SELECT TOP 3 [Region], 
       SUM(Sales) AS Total_Sales
FROM [KMS_Data]
GROUP BY [Region]
ORDER BY Total_Sales DESC;

-- Bottom 3 Regions
SELECT TOP 3 [Region], 
       SUM(Sales) AS Total_Sales
FROM (
    SELECT [Region], 
           SUM(Sales) AS Total_Sales
    FROM [KMS_Data]
    GROUP BY [Region]
) AS RegionSales
ORDER BY Total_Sales ASC;

-- Question 3: What were the total sales of appliances in Ontario?
SELECT SUM(Sales) AS Total_Appliance_Sales_Ontario
FROM [KMS_Data]
WHERE [Product Sub-Category] = 'Appliances'
  AND [Province] = 'Ontario';

-- Question 4: Advise the management of KMS on what to do to increase the revenue from the bottom 10 customers
-- Step 1: Identify bottom 10 customers by total sales
SELECT TOP 10 [Customer Name], 
             SUM(Sales) AS Total_Sales
FROM [KMS_Data]
GROUP BY [Customer Name]
ORDER BY Total_Sales ASC;
-- Recommendation: Offer targeted promotions, upselling strategies, or loyalty incentives to these customers.

-- Question 5: KMS incurred the most shipping cost using which shipping method?
SELECT [Ship Mode], 
       SUM([Shipping Cost]) AS Total_Shipping_Cost
FROM [KMS_Data]
GROUP BY [Ship Mode]
ORDER BY Total_Shipping_Cost DESC;

-- Case Scenario II

-- Question 6: Who are the most valuable customers, and what products or services do they typically purchase?
SELECT [Customer Name], 
       SUM(Sales) AS Total_Sales,
       STRING_AGG(DISTINCT [Product Category], ', ') AS Products_Purchased
FROM [KMS_Data]
GROUP BY [Customer Name]
ORDER BY Total_Sales DESC;

-- Question 7: Which small business customer had the highest sales?
SELECT TOP 1 [Customer Name], 
             SUM(Sales) AS Total_Sales
FROM [KMS_Data]
WHERE [Customer Segment] = 'Small Business'
GROUP BY [Customer Name]
ORDER BY Total_Sales DESC;

-- Question 8: Which Corporate Customer placed the most number of orders in 2009 – 2012?
SELECT TOP 1 [Customer Name], 
             COUNT(DISTINCT [Order ID]) AS Order_Count
FROM [KMS_Data]
WHERE [Customer Segment] = 'Corporate'
  AND YEAR([Order Date]) BETWEEN 2009 AND 2012
GROUP BY [Customer Name]
ORDER BY Order_Count DESC;

-- Question 9: Which consumer customer was the most profitable one?
SELECT TOP 1 [Customer Name], 
             SUM(Profit) AS Total_Profit
FROM [KMS_Data]
WHERE [Customer Segment] = 'Consumer'
GROUP BY [Customer Name]
ORDER BY Total_Profit DESC;

-- Question 10: Which customer returned items, and what segment do they belong to?
-- Note: Assuming a return column exists. If not, this query is a placeholder.
SELECT DISTINCT [Customer Name], [Customer Segment]
FROM [KMS_Data]
WHERE [Product Name] LIKE '%returned%' OR [Product Name] LIKE '%return%';

-- Question 11: Shipping cost appropriateness based on Order Priority
SELECT [Order Priority], [Ship Mode], 
       SUM([Shipping Cost]) AS Total_Shipping_Cost
FROM [KMS_Data]
GROUP BY [Order Priority], [Ship Mode]
ORDER BY [Order Priority], Total_Shipping_Cost DESC;

-- Recommendation: Evaluate if high-priority orders are utilizing fast methods like Express Air, and low-priority orders use economical modes like Delivery Truck.
