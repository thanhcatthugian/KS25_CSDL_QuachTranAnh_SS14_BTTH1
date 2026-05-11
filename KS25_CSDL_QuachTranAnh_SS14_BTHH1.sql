drop database if exists ss14btth1;
create database ss14btth1;
use ss14btth1;

create table accounts(
id int primary key auto_increment,
full_name varchar(20) not null,
balance decimal(18,2) not null
);

INSERT INTO accounts (full_name, balance) VALUES
('Nguyễn Văn An', 1000.00),
('Trần Thị Bình', 500.00),
('Lê Hoàng Cường', 45.00),    
('Phạm Minh Đức', 1500.50),
('Đặng Thu Hà', 2000.00),
('Bùi Xuân Huấn', 75.00),     
('Ngô Bảo Châu', 5000.00),
('Trương Gia Bình', 10000.00),
('Vũ Minh Quang', 30.00),     
('Đỗ Kim Phúc', 120.00);

delimiter //
start transaction;
insert into accounts(full_name,balance)
values
('Lê Văn C',500),
('Trần Thị D',300);
select * from accounts;
rollback;
commit;
// delimiter ;

select * from accounts;

delimiter //
create procedure sp_transfer_money(
	in sender_id int,
    in receiver_id int,
    in amount decimal(18,2),
    out p_ann varchar(100)
)
begin
    declare v_balance decimal(18,2);
    select balance into v_balance
    from accounts
    where id = sender_id;
    
	start transaction;
    if v_balance < 50 then
    set p_ann = 'Giao dịch thất bại: Số dư tối thiểu phải còn 50!';
    rollback;
    else
    update accounts
    set balance = balance - amount
    where id = sender_id;
    
    update accounts
    set balance = balance + amount
    where id = receiver_id;
    set p_ann = 'Đã chuyển thành công';
	commit;
    end if;
end
// delimiter ;

set @ann = '';
call sp_transfer_money(3,1,50,@ann);
select @ann;

call sp_transfer_money(1,3,50,@ann);
select @ann;