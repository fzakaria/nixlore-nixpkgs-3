From: "maggesi" <maggesi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname is broken
Date: Tue, 08 Dec 2015 17:51:29 +0000
Message-ID: <1248.c162959874@nixpkgs.nixlore.dev>
In-Reply-To: <1248@nixpkgs.nixlore.dev>
References: <1248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1248#issuecomment-162959874
X-GitHub-Login: maggesi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output of `hostname -a` is an empty string.
Here is its strace:

```
$ time strace hostname -a
execve("/run/current-system/sw/bin/hostname", ["hostname", "-a"], [/* 73 vars */]) = 0
brk(0)                                  = 0x9326000
mmap2(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xb7783000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
open("/run/opengl-driver/lib/tls/i686/sse2/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/run/opengl-driver/lib/tls/i686/sse2", 0xbfb36500) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver/lib/tls/i686/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/run/opengl-driver/lib/tls/i686", 0xbfb36500) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver/lib/tls/sse2/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/run/opengl-driver/lib/tls/sse2", 0xbfb36500) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver/lib/tls/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/run/opengl-driver/lib/tls", 0xbfb36500) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver/lib/i686/sse2/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/run/opengl-driver/lib/i686/sse2", 0xbfb36500) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver/lib/i686/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/run/opengl-driver/lib/i686", 0xbfb36500) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver/lib/sse2/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/run/opengl-driver/lib/sse2", 0xbfb36500) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/run/opengl-driver/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
open("/run/opengl-driver-32/lib/tls/i686/sse2/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/run/opengl-driver-32/lib/tls/i686/sse2", 0xbfb36500) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver-32/lib/tls/i686/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/run/opengl-driver-32/lib/tls/i686", 0xbfb36500) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver-32/lib/tls/sse2/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/run/opengl-driver-32/lib/tls/sse2", 0xbfb36500) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver-32/lib/tls/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/run/opengl-driver-32/lib/tls", 0xbfb36500) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver-32/lib/i686/sse2/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/run/opengl-driver-32/lib/i686/sse2", 0xbfb36500) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver-32/lib/i686/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/run/opengl-driver-32/lib/i686", 0xbfb36500) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver-32/lib/sse2/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/run/opengl-driver-32/lib/sse2", 0xbfb36500) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver-32/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/run/opengl-driver-32/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
open("/nix/store/pb6papnlgg62wkim7qsg8c2jw4izffx8-glibc-2.21/lib/tls/i686/sse2/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/nix/store/pb6papnlgg62wkim7qsg8c2jw4izffx8-glibc-2.21/lib/tls/i686/sse2", 0xbfb36500) = -1 ENOENT (No such file or directory)
open("/nix/store/pb6papnlgg62wkim7qsg8c2jw4izffx8-glibc-2.21/lib/tls/i686/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/nix/store/pb6papnlgg62wkim7qsg8c2jw4izffx8-glibc-2.21/lib/tls/i686", 0xbfb36500) = -1 ENOENT (No such file or directory)
open("/nix/store/pb6papnlgg62wkim7qsg8c2jw4izffx8-glibc-2.21/lib/tls/sse2/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/nix/store/pb6papnlgg62wkim7qsg8c2jw4izffx8-glibc-2.21/lib/tls/sse2", 0xbfb36500) = -1 ENOENT (No such file or directory)
open("/nix/store/pb6papnlgg62wkim7qsg8c2jw4izffx8-glibc-2.21/lib/tls/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/nix/store/pb6papnlgg62wkim7qsg8c2jw4izffx8-glibc-2.21/lib/tls", 0xbfb36500) = -1 ENOENT (No such file or directory)
open("/nix/store/pb6papnlgg62wkim7qsg8c2jw4izffx8-glibc-2.21/lib/i686/sse2/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/nix/store/pb6papnlgg62wkim7qsg8c2jw4izffx8-glibc-2.21/lib/i686/sse2", 0xbfb36500) = -1 ENOENT (No such file or directory)
open("/nix/store/pb6papnlgg62wkim7qsg8c2jw4izffx8-glibc-2.21/lib/i686/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/nix/store/pb6papnlgg62wkim7qsg8c2jw4izffx8-glibc-2.21/lib/i686", 0xbfb36500) = -1 ENOENT (No such file or directory)
open("/nix/store/pb6papnlgg62wkim7qsg8c2jw4izffx8-glibc-2.21/lib/sse2/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat64("/nix/store/pb6papnlgg62wkim7qsg8c2jw4izffx8-glibc-2.21/lib/sse2", 0xbfb36500) = -1 ENOENT (No such file or directory)
open("/nix/store/pb6papnlgg62wkim7qsg8c2jw4izffx8-glibc-2.21/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0`\211\1\0004\0\0\0"..., 512) = 512
fstat64(3, {st_mode=S_IFREG|0555, st_size=1912146, ...}) = 0
mmap2(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xb7782000
mmap2(NULL, 1714748, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0xb75df000
mmap2(0xb777c000, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x19d000) = 0xb777c000
mmap2(0xb777f000, 10812, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0xb777f000
close(3)                                = 0
mmap2(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xb75de000
set_thread_area({entry_number:-1, base_addr:0xb75de700, limit:1048575, seg_32bit:1, contents:0, read_exec_only:0, limit_in_pages:1, seg_not_present:0, useable:1}) = 0 (entry_number:6)
mprotect(0xb777c000, 8192, PROT_READ)   = 0
mprotect(0xb77a5000, 4096, PROT_READ)   = 0
uname({sysname="Linux", nodename="crystal", ...}) = 0
brk(0)                                  = 0x9326000
brk(0x9347000)                          = 0x9347000
getpid()                                = 4427
open("/etc/resolv.conf", O_RDONLY|O_CLOEXEC) = 3
fstat64(3, {st_mode=S_IFREG|0644, st_size=81, ...}) = 0
mmap2(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xb75dd000
read(3, "# Generated by resolvconf\ndomain"..., 4096) = 81
read(3, "", 4096)                       = 0
close(3)                                = 0
munmap(0xb75dd000, 4096)                = 0
socket(PF_LOCAL, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 3
connect(3, {sa_family=AF_LOCAL, sun_path="/var/run/nscd/socket"}, 110) = 0
send(3, "\2\0\0\0\r\0\0\0\6\0\0\0hosts\0", 18, MSG_NOSIGNAL) = 18
poll([{fd=3, events=POLLIN|POLLERR|POLLHUP}], 1, 5000) = 1 ([{fd=3, revents=POLLIN|POLLHUP}])
recvmsg(3, {msg_name(0)=NULL, msg_iov(2)=[{"hosts\0", 6}, {"\310O\3\0\0\0\0\0", 8}], msg_controllen=16, [{cmsg_len=16, cmsg_level=SOL_SOCKET, cmsg_type=SCM_RIGHTS, [4]}], msg_flags=MSG_CMSG_CLOEXEC}, MSG_CMSG_CLOEXEC) = 14
mmap2(NULL, 217032, PROT_READ, MAP_SHARED, 4, 0) = 0xb75a9000
close(4)                                = 0
close(3)                                = 0
socket(PF_LOCAL, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 3
connect(3, {sa_family=AF_LOCAL, sun_path="/var/run/nscd/socket"}, 110) = 0
send(3, "\2\0\0\0\5\0\0\0\10\0\0\0crystal\0", 20, MSG_NOSIGNAL) = 20
poll([{fd=3, events=POLLIN|POLLERR|POLLHUP}], 1, 5000) = 0 (Timeout)
close(3)                                = 0
open("/etc/nsswitch.conf", O_RDONLY|O_CLOEXEC) = 3
fstat64(3, {st_mode=S_IFREG|0444, st_size=172, ...}) = 0
mmap2(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xb75a8000
read(3, "passwd:    files \ngroup:     fil"..., 4096) = 172
read(3, "", 4096)                       = 0
close(3)                                = 0
munmap(0xb75a8000, 4096)                = 0
open("/run/opengl-driver/lib/libnss_files.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver-32/lib/libnss_files.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/nix/store/pb6papnlgg62wkim7qsg8c2jw4izffx8-glibc-2.21/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/nix/store/pb6papnlgg62wkim7qsg8c2jw4izffx8-glibc-2.21/lib/libnss_files.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0\200\32\0\0004\0\0\0"..., 512) = 512
fstat64(3, {st_mode=S_IFREG|0555, st_size=54298, ...}) = 0
mmap2(NULL, 50132, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0xb759c000
mmap2(0xb75a7000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xa000) = 0xb75a7000
close(3)                                = 0
mprotect(0xb75a7000, 4096, PROT_READ)   = 0
open("/etc/host.conf", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/etc/hosts", O_RDONLY|O_CLOEXEC)  = 3
fstat64(3, {st_mode=S_IFREG|0444, st_size=54, ...}) = 0
mmap2(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xb759b000
read(3, "127.0.0.1 localhost\n::1 localhos"..., 4096) = 54
read(3, "", 4096)                       = 0
close(3)                                = 0
munmap(0xb759b000, 4096)                = 0
open("/run/opengl-driver/lib/libnss_dns.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver-32/lib/libnss_dns.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/nix/store/pb6papnlgg62wkim7qsg8c2jw4izffx8-glibc-2.21/lib/libnss_dns.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0\340\v\0\0004\0\0\0"..., 512) = 512
fstat64(3, {st_mode=S_IFREG|0555, st_size=25279, ...}) = 0
mmap2(NULL, 24708, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0xb7595000
mmap2(0xb759a000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x4000) = 0xb759a000
close(3)                                = 0
open("/run/opengl-driver/lib/libresolv.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver-32/lib/libresolv.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/nix/store/pb6papnlgg62wkim7qsg8c2jw4izffx8-glibc-2.21/lib/libresolv.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0P&\0\0004\0\0\0"..., 512) = 512
fstat64(3, {st_mode=S_IFREG|0555, st_size=90945, ...}) = 0
mmap2(NULL, 92136, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0xb757e000
mmap2(0xb7591000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x12000) = 0xb7591000
mmap2(0xb7593000, 6120, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0xb7593000
close(3)                                = 0
mprotect(0xb7591000, 4096, PROT_READ)   = 0
mprotect(0xb759a000, 4096, PROT_READ)   = 0
socket(PF_INET, SOCK_DGRAM|SOCK_NONBLOCK, IPPROTO_IP) = 3
connect(3, {sa_family=AF_INET, sin_port=htons(53), sin_addr=inet_addr("192.168.1.1")}, 16) = 0
gettimeofday({1449595639, 203314}, NULL) = 0
poll([{fd=3, events=POLLOUT}], 1, 0)    = 1 ([{fd=3, revents=POLLOUT}])
send(3, "`[\1\0\0\1\0\0\0\0\0\0\7crystal\7homenet\rtel"..., 50, MSG_NOSIGNAL) = 50
poll([{fd=3, events=POLLIN}], 1, 5000)  = 1 ([{fd=3, revents=POLLIN}])
ioctl(3, FIONREAD, [50])                = 0
recvfrom(3, "`[\205\203\0\1\0\0\0\0\0\0\7crystal\7homenet\rtel"..., 1024, 0, {sa_family=AF_INET, sin_port=htons(53), sin_addr=inet_addr("192.168.1.1")}, [16]) = 50
close(3)                                = 0
socket(PF_INET, SOCK_DGRAM|SOCK_NONBLOCK, IPPROTO_IP) = 3
connect(3, {sa_family=AF_INET, sin_port=htons(53), sin_addr=inet_addr("192.168.1.1")}, 16) = 0
gettimeofday({1449595639, 208018}, NULL) = 0
poll([{fd=3, events=POLLOUT}], 1, 0)    = 1 ([{fd=3, revents=POLLOUT}])
send(3, "\304q\1\0\0\1\0\0\0\0\0\0\7crystal\0\0\34\0\1", 25, MSG_NOSIGNAL) = 25
poll([{fd=3, events=POLLIN}], 1, 5000)  = 0 (Timeout)
gettimeofday({1449595644, 212952}, NULL) = 0
poll([{fd=3, events=POLLOUT}], 1, 0)    = 1 ([{fd=3, revents=POLLOUT}])
send(3, "\304q\1\0\0\1\0\0\0\0\0\0\7crystal\0\0\34\0\1", 25, MSG_NOSIGNAL) = 25
poll([{fd=3, events=POLLIN}], 1, 5000)  = 0 (Timeout)
close(3)                                = 0
open("/run/opengl-driver/lib/libnss_myhostname.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver-32/lib/libnss_myhostname.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/nix/store/pb6papnlgg62wkim7qsg8c2jw4izffx8-glibc-2.21/lib/libnss_myhostname.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver/lib/libnss_mymachines.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver-32/lib/libnss_mymachines.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/nix/store/pb6papnlgg62wkim7qsg8c2jw4izffx8-glibc-2.21/lib/libnss_mymachines.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/etc/hosts", O_RDONLY|O_CLOEXEC)  = 3
fstat64(3, {st_mode=S_IFREG|0444, st_size=54, ...}) = 0
mmap2(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xb757d000
read(3, "127.0.0.1 localhost\n::1 localhos"..., 4096) = 54
close(3)                                = 0
munmap(0xb757d000, 4096)                = 0
fstat64(1, {st_mode=S_IFCHR|0620, st_rdev=makedev(136, 1), ...}) = 0
mmap2(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0xb757d000
write(1, "\n", 1
)                       = 1
exit_group(0)                           = ?
+++ exited with 0 +++

real    0m15.032s
user    0m0.003s
sys 0m0.005s
```
