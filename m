From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: newgrp in nix-shell gives "setgid: Operation not permitted"
Date: Tue, 08 Nov 2016 19:54:38 +0000
Message-ID: <20262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20262
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using `newgrp` inside a nix-shell, the group change fails with "setgid: Operation not permitted".  newgrp outside of a nix shell works as expected. Also, changing to the current group inside a nix-shell succeeds. I've confirmed this is a problem on Nixos and Ubuntu using Nix. The issue occurs with our without the dash login flag to newgrp.

### Steps to reproduce
```
nix-shell --pure -p shadow
newgrp - wheel # wheel is an example of one of a user's non-primary groups
```
log:
```
ryantm@home1 ~ (master)$ nixos-version
17.03pre94694.fa4167c (Gorilla)
ryantm@home1 ~ (master)$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
warning: Nix search path entry ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs’ does not exist, ignoring
"17.03pre95294.54a0e90"
ryantm@home1 ~ (master)$ whoami
ryantm
ryantm@home1 ~ (master)$ groups
users wheel networkmanager
ryantm@home1 ~ (master)$ nix-shell --pure -pshadow
error: getting status of ‘/home/ryantm/default.nix’: No such file or directory
ryantm@home1 ~ (master)$ nix-shell --pure -p shadow
warning: Nix search path entry ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs’ does not exist, ignoring

[nix-shell:~]$ whoami
ryantm

[nix-shell:~]$ groups
users wheel networkmanager

[nix-shell:~]$ newgrp - wheel
setgid: Operation not permitted

[nix-shell:~]$ exit
ryantm@home1 ~ (master)$ newgrp - wheel
WARNING: bad ownership on /nix/var/nix/profiles/per-user/
WARNING: bad ownership on /nix/var/nix/gcroots/per-user/
ryantm@home1 ~ (master)$ echo $?
0
ryantm@home1 ~ (master)$ logout
ryantm@home1 ~ (master)$ nix-shell --pure -p shadow
warning: Nix search path entry ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs’ does not exist, ignoring

[nix-shell:~]$ newgrp - wheel
setgid: Operation not permitted

[nix-shell:~]$ echo $?
1
```
strace:
```
ryantm@home1 ~ (master)$ nix-shell --pure -p shadow strace
[nix-shell:~]$ strace newgrp - wheel
execve("/nix/store/nzx36nwgdy04gwrlfqmrml0w2gh05vnh-shadow-4.2.1/bin/newgrp", ["newgrp", "-", "wheel"], [/* 47 vars */]) = 0
brk(NULL)                               = 0x857000
mmap(NULL, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f8fbffde000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
open("/nix/store/hwbvmr4imiyi5ziq6v2snynr7zf022b5-glibc-2.24/lib/tls/x86_64/libcrypt.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/hwbvmr4imiyi5ziq6v2snynr7zf022b5-glibc-2.24/lib/tls/x86_64", 0x7fff8705efb0) = -1 ENOENT (No such file or directory)
open("/nix/store/hwbvmr4imiyi5ziq6v2snynr7zf022b5-glibc-2.24/lib/tls/libcrypt.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/hwbvmr4imiyi5ziq6v2snynr7zf022b5-glibc-2.24/lib/tls", 0x7fff8705efb0) = -1 ENOENT (No such file or directory)
open("/nix/store/hwbvmr4imiyi5ziq6v2snynr7zf022b5-glibc-2.24/lib/x86_64/libcrypt.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/hwbvmr4imiyi5ziq6v2snynr7zf022b5-glibc-2.24/lib/x86_64", 0x7fff8705efb0) = -1 ENOENT (No such file or directory)
open("/nix/store/hwbvmr4imiyi5ziq6v2snynr7zf022b5-glibc-2.24/lib/libcrypt.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0 \v\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=57000, ...}) = 0
mmap(NULL, 2335072, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f8fbfb84000
mprotect(0x7f8fbfb90000, 2093056, PROT_NONE) = 0
mmap(0x7f8fbfd8f000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xb000) = 0x7f8fbfd8f000
mmap(0x7f8fbfd91000, 184672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f8fbfd91000
close(3)                                = 0
open("/nix/store/hwbvmr4imiyi5ziq6v2snynr7zf022b5-glibc-2.24/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\4\2\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=1908040, ...}) = 0
mmap(NULL, 3791104, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f8fbf7e6000
mprotect(0x7f8fbf97b000, 2093056, PROT_NONE) = 0
mmap(0x7f8fbfb7a000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x194000) = 0x7f8fbfb7a000
mmap(0x7f8fbfb80000, 14592, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f8fbfb80000
close(3)                                = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f8fbffdc000
arch_prctl(ARCH_SET_FS, 0x7f8fbffdc700) = 0
mprotect(0x7f8fbfb7a000, 16384, PROT_READ) = 0
mprotect(0x7f8fbfd8f000, 4096, PROT_READ) = 0
mprotect(0x607000, 4096, PROT_READ)     = 0
mprotect(0x7f8fbffe1000, 4096, PROT_READ) = 0
brk(NULL)                               = 0x857000
brk(0x878000)                           = 0x878000
getgid()                                = 100
open("/proc/self/loginuid", O_RDONLY)   = 3
read(3, "1000", 12)                     = 4
close(3)                                = 0
socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 3
connect(3, {sa_family=AF_UNIX, sun_path="/var/run/nscd/socket"}, 110) = 0
sendto(3, "\2\0\0\0\v\0\0\0\7\0\0\0passwd\0", 19, MSG_NOSIGNAL, NULL, 0) = 19
poll([{fd=3, events=POLLIN|POLLERR|POLLHUP}], 1, 5000) = 1 ([{fd=3, revents=POLLIN|POLLHUP}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="passwd\0", iov_len=7}, {iov_base="\310O\3\0\0\0\0\0", iov_len=8}], msg_iovlen=2, msg_control=[{cmsg_len=20, cmsg_level=SOL_SOCKET, cmsg_type=SCM_RIGHTS, cmsg_data=[4]}], msg_controllen=20, msg_flags=MSG_CMSG_CLOEXEC}, MSG_CMSG_CLOEXEC) = 15
mmap(NULL, 217032, PROT_READ, MAP_SHARED, 4, 0) = 0x7f8fbffa7000
close(4)                                = 0
close(3)                                = 0
getuid()                                = 1000
getgroups(16, [1, 57, 100])             = 3
socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 3
connect(3, {sa_family=AF_UNIX, sun_path="/var/run/nscd/socket"}, 110) = 0
sendto(3, "\2\0\0\0\f\0\0\0\6\0\0\0group\0", 18, MSG_NOSIGNAL, NULL, 0) = 18
poll([{fd=3, events=POLLIN|POLLERR|POLLHUP}], 1, 5000) = 1 ([{fd=3, revents=POLLIN|POLLHUP}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="group\0", iov_len=6}, {iov_base="\310O\3\0\0\0\0\0", iov_len=8}], msg_iovlen=2, msg_control=[{cmsg_len=20, cmsg_level=SOL_SOCKET, cmsg_type=SCM_RIGHTS, cmsg_data=[4]}], msg_controllen=20, msg_flags=MSG_CMSG_CLOEXEC}, MSG_CMSG_CLOEXEC) = 14
mmap(NULL, 217032, PROT_READ, MAP_SHARED, 4, 0) = 0x7f8fbff72000
close(4)                                = 0
close(3)                                = 0
open("/etc/nsswitch.conf", O_RDONLY|O_CLOEXEC) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=172, ...}) = 0
read(3, "passwd:    files \ngroup:     fil"..., 4096) = 172
read(3, "", 4096)                       = 0
close(3)                                = 0
open("/nix/store/hwbvmr4imiyi5ziq6v2snynr7zf022b5-glibc-2.24/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/nix/store/hwbvmr4imiyi5ziq6v2snynr7zf022b5-glibc-2.24/lib/libnss_files.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\320 \0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=55912, ...}) = 0
mmap(NULL, 2168280, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f8fbf5d4000
mprotect(0x7f8fbf5de000, 2097152, PROT_NONE) = 0
mmap(0x7f8fbf7de000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xa000) = 0x7f8fbf7de000
mmap(0x7f8fbf7e0000, 21976, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f8fbf7e0000
close(3)                                = 0
mprotect(0x7f8fbf7de000, 4096, PROT_READ) = 0
open("/etc/group", O_RDONLY|O_CLOEXEC)  = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=503, ...}) = 0
read(3, "root:x:0:\nwheel:x:1:ryantm\nkmem:"..., 4096) = 503
close(3)                                = 0
open("/etc/gshadow", O_RDONLY)          = -1 ENOENT (No such file or directory)
open("/etc/gshadow", O_RDONLY)          = -1 ENOENT (No such file or directory)
open("/etc/shadow", O_RDONLY|O_CLOEXEC) = -1 EACCES (Permission denied)
getuid()                                = 1000
open("/etc/login.defs", O_RDONLY)       = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=404, ...}) = 0
read(3, "DEFAULT_HOME yes\n\nSYS_UID_MIN  4"..., 4096) = 404
read(3, "", 4096)                       = 0
close(3)                                = 0
setgid(1)                               = -1 EPERM (Operation not permitted)
dup(2)                                  = 3
fcntl(3, F_GETFL)                       = 0x8002 (flags O_RDWR|O_LARGEFILE)
fstat(3, {st_mode=S_IFCHR|0620, st_rdev=makedev(136, 2), ...}) = 0
write(3, "setgid: Operation not permitted\n", 32setgid: Operation not permitted
) = 32
close(3)                                = 0
exit_group(1)                           = ?
+++ exited with 1 +++
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20262
