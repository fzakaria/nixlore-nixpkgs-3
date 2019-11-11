From: "jamii" <jamii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unixODBC drivers for sqlite seem to be broken
Date: Mon, 11 Nov 2019 22:34:46 +0000
Message-ID: <73258.c552647875@nixpkgs.nixlore.dev>
In-Reply-To: <73258@nixpkgs.nixlore.dev>
References: <73258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73258#issuecomment-552647875
X-GitHub-Login: jamii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

slencheck does succesfully open and read from the file, so it's probably misreporting the error:

``` bash
jamie@machine:~$ strace slencheck localdb1
execve("/run/current-system/sw/bin/slencheck", ["slencheck", "localdb1"], 0x7ffe3bc51828 /* 58 vars */) = 0
brk(NULL)                               = 0xf8f000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/04z8k5bdfs369ni9zmi8n2g9a7m2g5fb-unixODBC-2.3.7/lib/tls/haswell/x86_64/libodbc.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/04z8k5bdfs369ni9zmi8n2g9a7m2g5fb-unixODBC-2.3.7/lib/tls/haswell/x86_64", 0x7ffe5a8d9c10) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/04z8k5bdfs369ni9zmi8n2g9a7m2g5fb-unixODBC-2.3.7/lib/tls/haswell/libodbc.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/04z8k5bdfs369ni9zmi8n2g9a7m2g5fb-unixODBC-2.3.7/lib/tls/haswell", 0x7ffe5a8d9c10) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/04z8k5bdfs369ni9zmi8n2g9a7m2g5fb-unixODBC-2.3.7/lib/tls/x86_64/libodbc.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/04z8k5bdfs369ni9zmi8n2g9a7m2g5fb-unixODBC-2.3.7/lib/tls/x86_64", 0x7ffe5a8d9c10) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/04z8k5bdfs369ni9zmi8n2g9a7m2g5fb-unixODBC-2.3.7/lib/tls/libodbc.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/04z8k5bdfs369ni9zmi8n2g9a7m2g5fb-unixODBC-2.3.7/lib/tls", 0x7ffe5a8d9c10) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/04z8k5bdfs369ni9zmi8n2g9a7m2g5fb-unixODBC-2.3.7/lib/haswell/x86_64/libodbc.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/04z8k5bdfs369ni9zmi8n2g9a7m2g5fb-unixODBC-2.3.7/lib/haswell/x86_64", 0x7ffe5a8d9c10) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/04z8k5bdfs369ni9zmi8n2g9a7m2g5fb-unixODBC-2.3.7/lib/haswell/libodbc.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/04z8k5bdfs369ni9zmi8n2g9a7m2g5fb-unixODBC-2.3.7/lib/haswell", 0x7ffe5a8d9c10) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/04z8k5bdfs369ni9zmi8n2g9a7m2g5fb-unixODBC-2.3.7/lib/x86_64/libodbc.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/04z8k5bdfs369ni9zmi8n2g9a7m2g5fb-unixODBC-2.3.7/lib/x86_64", 0x7ffe5a8d9c10) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/04z8k5bdfs369ni9zmi8n2g9a7m2g5fb-unixODBC-2.3.7/lib/libodbc.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0 \207\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=508776, ...}) = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f6aab48c000
mmap(NULL, 492376, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f6aab413000
mprotect(0x7f6aab41b000, 413696, PROT_NONE) = 0
mmap(0x7f6aab41b000, 335872, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x8000) = 0x7f6aab41b000
mmap(0x7f6aab46d000, 73728, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x5a000) = 0x7f6aab46d000
mmap(0x7f6aab480000, 32768, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x6c000) = 0x7f6aab480000
mmap(0x7f6aab488000, 13144, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f6aab488000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/04z8k5bdfs369ni9zmi8n2g9a7m2g5fb-unixODBC-2.3.7/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/tls/haswell/x86_64/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/tls/haswell/x86_64", 0x7ffe5a8d9be0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/tls/haswell/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/tls/haswell", 0x7ffe5a8d9be0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/tls/x86_64/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/tls/x86_64", 0x7ffe5a8d9be0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/tls/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/tls", 0x7ffe5a8d9be0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/haswell/x86_64/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/haswell/x86_64", 0x7ffe5a8d9be0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/haswell/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/haswell", 0x7ffe5a8d9be0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/x86_64/libpthread.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/x86_64", 0x7ffe5a8d9be0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/libpthread.so.0", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\300k\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=146424, ...}) = 0
mmap(NULL, 131664, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f6aab3f2000
mmap(0x7f6aab3f8000, 61440, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x6000) = 0x7f6aab3f8000
mmap(0x7f6aab407000, 24576, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x15000) = 0x7f6aab407000
mmap(0x7f6aab40d000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1a000) = 0x7f6aab40d000
mmap(0x7f6aab40f000, 12880, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f6aab40f000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/04z8k5bdfs369ni9zmi8n2g9a7m2g5fb-unixODBC-2.3.7/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\260,\2\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=2015288, ...}) = 0
mmap(NULL, 1792416, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f6aab23c000
mmap(0x7f6aab25e000, 1298432, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x22000) = 0x7f6aab25e000
mmap(0x7f6aab39b000, 315392, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x15f000) = 0x7f6aab39b000
mmap(0x7f6aab3e8000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1ab000) = 0x7f6aab3e8000
mmap(0x7f6aab3ee000, 14752, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f6aab3ee000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0 \21\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=18520, ...}) = 0
mmap(NULL, 16528, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f6aab237000
mmap(0x7f6aab238000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000) = 0x7f6aab238000
mmap(0x7f6aab239000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f6aab239000
mmap(0x7f6aab23a000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7f6aab23a000
close(3)                                = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f6aab235000
arch_prctl(ARCH_SET_FS, 0x7f6aab235b80) = 0
mprotect(0x7f6aab3e8000, 16384, PROT_READ) = 0
mprotect(0x7f6aab23a000, 4096, PROT_READ) = 0
mprotect(0x7f6aab40d000, 4096, PROT_READ) = 0
mprotect(0x7f6aab480000, 4096, PROT_READ) = 0
mprotect(0x403000, 4096, PROT_READ)     = 0
mprotect(0x7f6aab4b4000, 4096, PROT_READ) = 0
set_tid_address(0x7f6aab235e50)         = 7112
set_robust_list(0x7f6aab235e60, 24)     = 0
rt_sigaction(SIGRTMIN, {sa_handler=0x7f6aab3f8640, sa_mask=[], sa_flags=SA_RESTORER|SA_SIGINFO, sa_restorer=0x7f6aab404860}, NULL, 8) = 0
rt_sigaction(SIGRT_1, {sa_handler=0x7f6aab3f86d0, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART|SA_SIGINFO, sa_restorer=0x7f6aab404860}, NULL, 8) = 0
rt_sigprocmask(SIG_UNBLOCK, [RTMIN RT_1], NULL, 8) = 0
prlimit64(0, RLIMIT_STACK, NULL, {rlim_cur=8192*1024, rlim_max=RLIM64_INFINITY}) = 0
brk(NULL)                               = 0xf8f000
brk(0xfb0000)                           = 0xfb0000
openat(AT_FDCWD, "/etc/odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=453, ...}) = 0
read(3, "[MariaDB]\nDescription = MariaDB "..., 4096) = 453
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=85, ...}) = 0
read(3, "[MariaDB]\ndriver = /home/jamie/m"..., 4096) = 85
read(3, "", 4096)                       = 0
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=453, ...}) = 0
read(3, "[MariaDB]\nDescription = MariaDB "..., 4096) = 453
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=85, ...}) = 0
read(3, "[MariaDB]\ndriver = /home/jamie/m"..., 4096) = 85
read(3, "", 4096)                       = 0
read(3, "", 4096)                       = 0
close(3)                                = 0
getuid()                                = 1000
socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 3
connect(3, {sa_family=AF_UNIX, sun_path="/var/run/nscd/socket"}, 110) = -1 ENOENT (No such file or directory)
close(3)                                = 0
socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 3
connect(3, {sa_family=AF_UNIX, sun_path="/var/run/nscd/socket"}, 110) = -1 ENOENT (No such file or directory)
close(3)                                = 0
openat(AT_FDCWD, "/etc/nsswitch.conf", O_RDONLY|O_CLOEXEC) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=219, ...}) = 0
read(3, "passwd:    files mymachines syst"..., 4096) = 219
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/libnss_files.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\3402\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=65104, ...}) = 0
mmap(NULL, 83528, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f6aab220000
mmap(0x7f6aab223000, 28672, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x3000) = 0x7f6aab223000
mmap(0x7f6aab22a000, 12288, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xa000) = 0x7f6aab22a000
mmap(0x7f6aab22d000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xc000) = 0x7f6aab22d000
mmap(0x7f6aab22f000, 22088, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f6aab22f000
close(3)                                = 0
mprotect(0x7f6aab22d000, 4096, PROT_READ) = 0
openat(AT_FDCWD, "/etc/passwd", O_RDONLY|O_CLOEXEC) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=4055, ...}) = 0
read(3, "root:x:0:0:System administrator:"..., 4096) = 4055
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbc.ini", O_WRONLY|O_CREAT|O_APPEND, 0666) = 3
lseek(3, 0, SEEK_END)                   = 224
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbc.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=224, ...}) = 0
read(3, "[localdb]\nDescription         = "..., 4096) = 224
read(3, "", 4096)                       = 0
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbc.ini", O_RDONLY) = 3
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbc.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=313, ...}) = 0
read(3, "[localdb1]\nDriver = SQLite\nDatab"..., 4096) = 313
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=453, ...}) = 0
read(3, "[MariaDB]\nDescription = MariaDB "..., 4096) = 453
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=85, ...}) = 0
read(3, "[MariaDB]\ndriver = /home/jamie/m"..., 4096) = 85
read(3, "", 4096)                       = 0
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=453, ...}) = 0
read(3, "[MariaDB]\nDescription = MariaDB "..., 4096) = 453
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=85, ...}) = 0
read(3, "[MariaDB]\ndriver = /home/jamie/m"..., 4096) = 85
read(3, "", 4096)                       = 0
read(3, "", 4096)                       = 0
close(3)                                = 0
getuid()                                = 1000
openat(AT_FDCWD, "/etc/passwd", O_RDONLY|O_CLOEXEC) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=4055, ...}) = 0
read(3, "root:x:0:0:System administrator:"..., 4096) = 4055
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbc.ini", O_WRONLY|O_CREAT|O_APPEND, 0666) = 3
lseek(3, 0, SEEK_END)                   = 224
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbc.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=224, ...}) = 0
read(3, "[localdb]\nDescription         = "..., 4096) = 224
read(3, "", 4096)                       = 0
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbc.ini", O_RDONLY) = 3
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbc.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=313, ...}) = 0
read(3, "[localdb1]\nDriver = SQLite\nDatab"..., 4096) = 313
read(3, "", 4096)                       = 0
close(3)                                = 0
getuid()                                = 1000
openat(AT_FDCWD, "/etc/passwd", O_RDONLY|O_CLOEXEC) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=4055, ...}) = 0
read(3, "root:x:0:0:System administrator:"..., 4096) = 4055
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbc.ini", O_WRONLY|O_CREAT|O_APPEND, 0666) = 3
lseek(3, 0, SEEK_END)                   = 224
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbc.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=224, ...}) = 0
read(3, "[localdb]\nDescription         = "..., 4096) = 224
read(3, "", 4096)                       = 0
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbc.ini", O_RDONLY) = 3
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbc.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=313, ...}) = 0
read(3, "[localdb1]\nDriver = SQLite\nDatab"..., 4096) = 313
read(3, "", 4096)                       = 0
close(3)                                = 0
getuid()                                = 1000
openat(AT_FDCWD, "/etc/passwd", O_RDONLY|O_CLOEXEC) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=4055, ...}) = 0
read(3, "root:x:0:0:System administrator:"..., 4096) = 4055
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbc.ini", O_WRONLY|O_CREAT|O_APPEND, 0666) = 3
lseek(3, 0, SEEK_END)                   = 224
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbc.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=224, ...}) = 0
read(3, "[localdb]\nDescription         = "..., 4096) = 224
read(3, "", 4096)                       = 0
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbc.ini", O_RDONLY) = 3
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbc.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=313, ...}) = 0
read(3, "[localdb1]\nDriver = SQLite\nDatab"..., 4096) = 313
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=453, ...}) = 0
read(3, "[MariaDB]\nDescription = MariaDB "..., 4096) = 453
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=85, ...}) = 0
read(3, "[MariaDB]\ndriver = /home/jamie/m"..., 4096) = 85
read(3, "", 4096)                       = 0
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=453, ...}) = 0
read(3, "[MariaDB]\nDescription = MariaDB "..., 4096) = 453
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=85, ...}) = 0
read(3, "[MariaDB]\ndriver = /home/jamie/m"..., 4096) = 85
read(3, "", 4096)                       = 0
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=453, ...}) = 0
read(3, "[MariaDB]\nDescription = MariaDB "..., 4096) = 453
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=85, ...}) = 0
read(3, "[MariaDB]\ndriver = /home/jamie/m"..., 4096) = 85
read(3, "", 4096)                       = 0
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=453, ...}) = 0
read(3, "[MariaDB]\nDescription = MariaDB "..., 4096) = 453
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=85, ...}) = 0
read(3, "[MariaDB]\ndriver = /home/jamie/m"..., 4096) = 85
read(3, "", 4096)                       = 0
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=453, ...}) = 0
read(3, "[MariaDB]\nDescription = MariaDB "..., 4096) = 453
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=85, ...}) = 0
read(3, "[MariaDB]\ndriver = /home/jamie/m"..., 4096) = 85
read(3, "", 4096)                       = 0
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=453, ...}) = 0
read(3, "[MariaDB]\nDescription = MariaDB "..., 4096) = 453
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=85, ...}) = 0
read(3, "[MariaDB]\ndriver = /home/jamie/m"..., 4096) = 85
read(3, "", 4096)                       = 0
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=453, ...}) = 0
read(3, "[MariaDB]\nDescription = MariaDB "..., 4096) = 453
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=85, ...}) = 0
read(3, "[MariaDB]\ndriver = /home/jamie/m"..., 4096) = 85
read(3, "", 4096)                       = 0
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=453, ...}) = 0
read(3, "[MariaDB]\nDescription = MariaDB "..., 4096) = 453
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=85, ...}) = 0
read(3, "[MariaDB]\ndriver = /home/jamie/m"..., 4096) = 85
read(3, "", 4096)                       = 0
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=453, ...}) = 0
read(3, "[MariaDB]\nDescription = MariaDB "..., 4096) = 453
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=85, ...}) = 0
read(3, "[MariaDB]\ndriver = /home/jamie/m"..., 4096) = 85
read(3, "", 4096)                       = 0
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=453, ...}) = 0
read(3, "[MariaDB]\nDescription = MariaDB "..., 4096) = 453
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=85, ...}) = 0
read(3, "[MariaDB]\ndriver = /home/jamie/m"..., 4096) = 85
read(3, "", 4096)                       = 0
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/etc/odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=453, ...}) = 0
read(3, "[MariaDB]\nDescription = MariaDB "..., 4096) = 453
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/home/jamie/.odbcinst.ini", O_RDONLY) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=85, ...}) = 0
read(3, "[MariaDB]\ndriver = /home/jamie/m"..., 4096) = 85
read(3, "", 4096)                       = 0
read(3, "", 4096)                       = 0
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/gconv/gconv-modules.cache", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27/lib/gconv/gconv-modules", O_RDONLY|O_CLOEXEC) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=56282, ...}) = 0
read(3, "# GNU libc iconv configuration.\n"..., 4096) = 4096
read(3, "1002//\tJUS_I.B1.002//\nmodule\tJUS"..., 4096) = 4096
read(3, "ISO-IR-110//\t\tISO-8859-4//\nalias"..., 4096) = 4096
read(3, "\t\tISO-8859-14//\nalias\tISO_8859-1"..., 4096) = 4096
read(3, "IC-ES//\nalias\tEBCDICES//\t\tEBCDIC"..., 4096) = 4096
read(3, "DIC-CP-ES//\t\tIBM284//\nalias\tCSIB"..., 4096) = 4096
read(3, "\tIBM863//\nalias\tOSF1002035F//\t\tI"..., 4096) = 4096
read(3, "37//\t\tIBM937//\nmodule\tIBM937//\t\t"..., 4096) = 4096
read(3, "JIS//\t\t\tEUC-JP//\nmodule\tEUC-JP//"..., 4096) = 4096
read(3, "ias\tISO2022CN//\t\tISO-2022-CN//\nm"..., 4096) = 4096
brk(0xfd1000)                           = 0xfd1000
read(3, "_5427-EXT//\nalias\tISO_5427EXT//\t"..., 4096) = 4096
read(3, "st\nmodule\tMAC-SAMI//\t\tINTERNAL\t\t"..., 4096) = 4096
read(3, "rom\t\t\tto\t\t\tmodule\t\tcost\nalias\tIB"..., 4096) = 4096
read(3, "TERNAL\t\tIBM9448\t\t1\nmodule\tINTERN"..., 4096) = 3034
read(3, "", 4096)                       = 0
close(3)                                = 0
futex(0x7f6aab3ed868, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7f6aab23b048, FUTEX_WAKE_PRIVATE, 2147483647) = 0
openat(AT_FDCWD, "/nix/store/7msjzh3fw2xq3xdrsprbzlwbznw3da1f-sqlite-connector-odbc-0.9993/lib/libsqlite3odbc.so", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\340\205\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=198760, ...}) = 0
mmap(NULL, 189064, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f6aab1f1000
mmap(0x7f6aab1f9000, 106496, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x8000) = 0x7f6aab1f9000
mmap(0x7f6aab213000, 24576, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x22000) = 0x7f6aab213000
mmap(0x7f6aab219000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x27000) = 0x7f6aab219000
mmap(0x7f6aab21f000, 648, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f6aab21f000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/04z8k5bdfs369ni9zmi8n2g9a7m2g5fb-unixODBC-2.3.7/lib/libodbcinst.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0P5\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=122832, ...}) = 0
mmap(NULL, 119192, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f6aab1d3000
mmap(0x7f6aab1d6000, 65536, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x3000) = 0x7f6aab1d6000
mmap(0x7f6aab1e6000, 24576, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x13000) = 0x7f6aab1e6000
mmap(0x7f6aab1ec000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x18000) = 0x7f6aab1ec000
mmap(0x7f6aab1ee000, 8600, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f6aab1ee000
close(3)                                = 0
mprotect(0x7f6aab1ec000, 4096, PROT_READ) = 0
munmap(0x7f6aab1f1000, 189064)          = 0
munmap(0x7f6aab1d3000, 119192)          = 0
write(2, "slencheck: error from driver cal"..., 48slencheck: error from driver calling SQLConnect
) = 48
write(2, "\t[01000]:0:[unixODBC][Driver Man"..., 166	[01000]:0:[unixODBC][Driver Manager]Can't open lib '/nix/store/7msjzh3fw2xq3xdrsprbzlwbznw3da1f-sqlite-connector-odbc-0.9993/lib/libsqlite3odbc.so' : file not found
) = 166
exit_group(-1)                          = ?
+++ exited with 255 +++
```
