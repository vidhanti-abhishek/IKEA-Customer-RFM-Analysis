

use IKIYdata;



select COUNT (*)  as row_number from dbo.[2009 to 2010];
select COUNT (*)  as row_numbersecon from dbo.[2010 to 2011];

--##combine the both table and correct the data type of the of  the table 

select 
Invoice ,StockCode ,Description ,Quantity ,

COALESCE(
 TRY_CONVERT (datetime2,InvoiceDate, 120),
 TRY_CONVERT(datetime2, InvoiceDate, 105)) as Invoicedate,

 TRY_CONVERT (decimal(10,2),Price) as Price,
Customer_ID , Country,'2009-2010' as SourceSheet
INTO dbo.Retailshop
fRom dbo.[2009 to 2010]

UNION ALL

select 
Invoice ,StockCode ,Description ,Quantity ,

COALESCE(
 TRY_CONVERT (datetime2,InvoiceDate, 120),
 TRY_CONVERT(datetime2, InvoiceDate, 105)) as Invoicedate,

 TRY_CONVERT (decimal(10,2),Price) as Price,
Customer_ID , Country,'2009-2010' as SourceSheet
fRom dbo.[2010 to 2011];


SELECT COUNT(*) as total_rows FROM dbo.Retailshop;


 select count(*) as nulldate from dbo.Retailshop where InvoiceDate is null;

 select count(*)as null_value from dbo.Retailshop where Price is null;
 select count(*) as nullchefck from dbo.Retailshop where Customer_id is null;

																						--here 243007 misseed
 --negative and zero qantity chceck 

 select  count(*) as negativeorzero from dbo.Retailshop															--22950 value found 
 where Quantity <=0;

 --missing discription check																				--4382 missed
 select count(*) as  missdis from  dbo.Retailshop 
 where Description is null;

 --## diuplicate row

SELECT
    Invoice,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    Price,
    Customer_ID,
    Country,
    COUNT(*) AS ExactDuplicate
FROM dbo.Retailshop
GROUP BY
    Invoice,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    Price,
    Customer_ID,
    Country
HAVING COUNT(*) > 1;

--now we are going to remove our deplicate  ,here we start the data cleaning onwards 
--into dbo.cleandataset we create new clean file that there only the clean data itis


with remove_duplicate as (
select * ,
row_number() over (partition by Invoice,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    Price,
    Customer_ID, Country  order by (select NULL))as rownum from dbo.Retailshop

    )
    select  Invoice,StockCode, Description, Quantity,InvoiceDate, Price,Customer_ID,Country
    into dbo.cleandataset from remove_duplicate
    where  rownum =1;



 

    --here i am checking the dataset and remove the duplicate value from my dataset and make a clean and clear datasert 






--    with remove_duplicate as (
--select * ,
--row_number() over (partition by Invoice,
--    StockCode,
--    Description,
--    Quantity,
--    InvoiceDate,
--    Price,
--    Customer_ID, Country  order by (select NULL))as rownum from dbo.Retailshop

--    )
--    select  Invoice,StockCode, Description, Quantity,InvoiceDate, Price,Customer_ID,Country
--    into dbo.cleandataset from remove_duplicate
--    where  rownum =1;










