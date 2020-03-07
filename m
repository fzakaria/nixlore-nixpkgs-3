From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add settings and configFile option
Date: Sat, 07 Mar 2020 08:32:33 +0000
Message-ID: <81940.c596061769@nixpkgs.nixlore.dev>
In-Reply-To: <81940@nixpkgs.nixlore.dev>
References: <81940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81940#issuecomment-596061769
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not working this configuration:
```
    ...
    mysqldump = {
      quick;
      max_allowed_packet = "16M";
    };
    ...
```
error: 
```
syntax error, unexpected ';', at /home/user/works/nixops/deploy/hetzner-all/pve2-test/mysql.nix:57:45
```

if use package mariadb.server builded `withoutClient = true;` error:
```
2mcwly6c6yz8rf70ikz7zjjf278g2gfi-mysql-setup[96574]: /nix/store/2mcwly6c6yz8rf70ikz7zjjf278g2gfi-mysql-setup: line 30: /nix/store/9zjrpl0blyi7rzlzsd2nx4pjjacgpybx-mariadb-server-10.3.22/bin/mysql: No such file or directory
```

After this update poorly view the current configuration /etc/my.cnf.
Example after:
```
[client]
default_character_set=utf8mb4

[myisamchk]
key_buffer_size=256M
myisam_sort_buffer_size=256M
read_buffer_size=2M

[mysql]
default_character_set=utf8mb4

[mysqld]
aria_log_dir_path=/var/data/db/mysql/dblogs
aria_sort_buffer_size=2M
back_log=2048
bind_address=0.0.0.0
binlog_cache_size=2M
binlog_format=ROW
character_set_server=utf8mb4
collation_server=utf8mb4_unicode_ci
datadir=/var/data/db/mysql/db
default_storage_engine=InnoDB
expire_logs_days=7
innodb_autoinc_lock_mode=1
innodb_buffer_pool_dump_at_shutdown=ON
innodb_buffer_pool_load_at_startup=ON
innodb_buffer_pool_size=256M
innodb_compression_algorithm=lz4
innodb_compression_default=ON
innodb_data_file_path=ibdata1:12M:autoextend
innodb_data_home_dir=/var/data/db/mysql/db
innodb_defragment=ON
innodb_file_per_table=ON
innodb_flush_log_at_trx_commit=2
innodb_flush_method=O_DIRECT
innodb_log_buffer_size=16M
innodb_log_checksums=ON
innodb_log_compressed_pages=ON
innodb_log_file_size=128M
innodb_log_group_home_dir=/var/data/db/mysql/dblogs
innodb_max_dirty_pages_pct=5
innodb_sort_buffer_size=2M
innodb_temp_data_file_path=ibtmp1:12M:autoextend
innodb_thread_concurrency=16
interactive_timeout=3600
join_buffer_size=256K
key_buffer_size=16M
key_cache_division_limit=70
log_bin=/var/data/db/mysql/dblogs/mysql_bin.log
log_bin_index=/var/data/db/mysql/dblogs/mysql_bin.index
log_error=/var/data/db/logs/mysql_error.log
log_warnings=2
long_query_time=0.500000
max_allowed_packet=32M
max_binlog_cache_size=4G
max_binlog_size=256M
max_connect_errors=10240
max_connections=1024
max_heap_table_size=1024M
max_user_connections=128
myisam_sort_buffer_size=2M
performance_schema=OFF
plugin-load-add=ha_rocksdb.so;ha_tokudb.so
port=3306
query_cache_limit=2M
query_cache_size=32M
query_cache_type=ON
read_buffer_size=2M
read_rnd_buffer_size=2M
relay_log=/var/data/db/mysql/dblogs/mysql_relay_bin.log
rocksdb_datadir=/var/data/db/mysql/db_rocksdb
secure_auth=ON
skip_name_resolve=ON
slow_query_log=ON
slow_query_log_file=/var/data/db/logs/mysql_slow.log
sort_buffer_size=2M
symbolic_links=OFF
sync_binlog=0
table_definition_cache=4096
table_open_cache=2048
thread_cache_size=64
thread_handling=pool-of-threads
thread_pool_size=8
tmp_table_size=1024M
tokudb_data_dir=/var/data/db/mysql/db_tokudb
tokudb_dir_per_db=ON
tokudb_log_dir=/var/data/db/mysql/dblogs
transaction_isolation=READ-COMMITTED
wait_timeout=3600

[mysqld_safe]
collation_server=utf8mb4_unicode_ci
default_character_set=utf8mb4
log_error=/var/data/db/logs/mysql_error.log
malloc-lib=/nix/store/k78fbnb3167dwiryiv12fanaqp9j575g-jemalloc-4.5.0/lib/libjemalloc.so
```
Before:
```
[mysqld]
port = 3306
datadir = /var/data/db/mysql/db

### Paths
datadir = /var/data/db/mysql/db
innodb_data_home_dir = /var/data/db/mysql/db
innodb_log_group_home_dir = /var/data/db/mysql/dblogs
aria_log_dir_path = /var/data/db/mysql/dblogs
innodb_data_file_path = ibdata1:12M:autoextend
innodb_temp_data_file_path = ibtmp1:12M:autoextend

### General options
character_set_server = utf8mb4
collation_server = utf8mb4_unicode_ci
default_storage_engine = InnoDB
innodb_autoinc_lock_mode = 1
innodb_defragment = ON
innodb_compression_algorithm = lz4
innodb_compression_default = ON
innodb_file_per_table = ON
innodb_flush_method = O_DIRECT
innodb_flush_log_at_trx_commit = 2
innodb_max_dirty_pages_pct = 5
innodb_buffer_pool_load_at_startup = ON
innodb_buffer_pool_dump_at_shutdown = ON
performance_schema = OFF
symbolic_links = OFF
transaction_isolation = READ-COMMITTED

### Connections
bind_address = 0.0.0.0
back_log = 2048
max_allowed_packet = 32M
max_connect_errors = 10240
max_connections = 1024
max_user_connections = 128
secure_auth = ON
skip_name_resolve = ON

### Threads
innodb_thread_concurrency = 16
thread_cache_size = 64
thread_handling = pool-of-threads
thread_pool_size = 8

### Timeout
wait_timeout = 3600
interactive_timeout = 3600

### Logs
innodb_log_file_size = 128M
innodb_log_checksums = ON
innodb_log_compressed_pages = ON
innodb_log_buffer_size = 16M
log_error = /var/data/db/logs/mysql_error.log
log_warnings = 2
long_query_time = 0.500000
slow_query_log_file = /var/data/db/logs/mysql_slow.log
slow_query_log = ON

### Binlogs
binlog_format = ROW
expire_logs_days = 7
log_bin = /var/data/db/mysql/dblogs/mysql_bin.log
log_bin_index = /var/data/db/mysql/dblogs/mysql_bin.index
relay_log = /var/data/db/mysql/dblogs/mysql_relay_bin.log
binlog_cache_size = 2M
max_binlog_size = 256M
max_binlog_cache_size = 4G
sync_binlog = 0

### Buffers
aria_sort_buffer_size = 2M
innodb_sort_buffer_size = 2M
myisam_sort_buffer_size = 2M
sort_buffer_size = 2M
join_buffer_size = 256K
key_buffer_size = 16M
read_buffer_size = 2M
read_rnd_buffer_size = 2M
innodb_buffer_pool_size = 256M

### Caches
query_cache_type = ON
query_cache_limit = 2M
query_cache_size = 32M
key_cache_division_limit = 70
table_definition_cache = 4096
table_open_cache = 2048
max_heap_table_size = 1024M
tmp_table_size = 1024M

### zfs
innodb_doublewrite = OFF
innodb_compression_algorithm = none
innodb_compression_default = OFF
innodb_use_atomic_writes = OFF
innodb_use_native_aio = OFF

### zfs, checksums
#aria_page_checksum = OFF
#innodb_checksums = OFF
#innodb_checksum_algorithm = NONE
#innodb_log_checksums = OFF
#binlog_checksum = NONE

### RocksDB
plugin-load-add = ha_rocksdb.so
rocksdb_datadir = /var/data/db/mysql/db_rocksdb

### TokuDB
plugin-load-add = ha_tokudb.so
tokudb_dir_per_db = ON
tokudb_data_dir = /var/data/db/mysql/db_tokudb
tokudb_log_dir = /var/data/db/mysql/dblogs

[client]
default_character_set = utf8mb4

[mysql]
default_character_set = utf8mb4

[mysqld_safe]
default_character_set = utf8mb4
collation_server = utf8mb4_unicode_ci
log_error = /var/data/db/logs/mysql_error.log

### TokuDB
malloc-lib = /nix/store/k78fbnb3167dwiryiv12fanaqp9j575g-jemalloc-4.5.0/lib/libjemalloc.so

[mysqldump]
quick
max_allowed_packet = 16M

[myisamchk]
key_buffer_size = 256M
myisam_sort_buffer_size = 256M
read_buffer_size = 2M

```
