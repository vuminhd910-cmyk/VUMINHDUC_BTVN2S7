select sum(total_spent) 
from( 
select student_id, sum(amount) as total_spent 
from payments 
group by student_id 
having sum(amount) > 1000000 
) as VIP_students; 

-- giải thích mỗi kết quả trả ra dưới dạng một bảng đều cần có một bí danh AS để đặt tên cho cột , 
-- câu lệnh trước sai vì không có AS  
