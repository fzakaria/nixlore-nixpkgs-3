From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 19:26:36 +0000
Message-ID: <9840.c139910714@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139910714
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah.
```
sven@linux-etoq:~/projects/nixpkgs/test/result/lib/redeclipse> LD_LIBRARY_PATH=~/libgl-shim/ gdb ./redeclipse
GNU gdb (GDB; openSUSE 13.1) 7.6.50.20130731-cvs
Copyright (C) 2013 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.  Type "show copying"
and "show warranty" for details.
This GDB was configured as "x86_64-suse-linux".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<http://bugs.opensuse.org/>.
Find the GDB manual and other documentation resources online at:
<http://www.gnu.org/software/gdb/documentation/>.
For help, type "help".
Type "apropos word" to search for commands related to "word".
..
Reading symbols from /nix/store/wbiq5zzdzc0d2j3y6g0yfy06qbi0i8lw-red-eclipse-1.5.3/lib/redeclipse/redeclipse...(no debugging symbols found)...done.
(gdb) run
Starting program: /nix/store/wbiq5zzdzc0d2j3y6g0yfy06qbi0i8lw-red-eclipse-1.5.3/lib/redeclipse/redeclipse 
warning: File "/nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libthread_db-1.0.so" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load".
To enable execution of this file add
    add-auto-load-safe-path /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libthread_db-1.0.so
line to your configuration file "/home/sven/.gdbinit".
To completely disable this security protection add
    set auto-load safe-path /
line to your configuration file "/home/sven/.gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
    info "(gdb)Auto-loading safe path"
warning: Unable to find libthread_db matching inferior's thread library, thread debugging will not be available.
Missing separate debuginfo for /home/sven/libgl-shim/libGL.so.1
warning: File "/nix/store/kpzihgr24vi2rrxcdfv3grnfcaw7jvf4-gcc-4.9.3/lib/libstdc++.so.6.0.20-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load".
Missing separate debuginfo for /usr/lib64/libXext.so.6
Try: zypper install -C "debuginfo(build-id)=0807b733a052985c11b6dc268d24d7be6fde68a1"
Missing separate debuginfo for /usr/lib64/libxcb.so.1
Try: zypper install -C "debuginfo(build-id)=d3ca8665813dd850a9dc3d83639d23b9dd099cf2"
Missing separate debuginfo for /usr/lib64/libXau.so.6
Try: zypper install -C "debuginfo(build-id)=1d9338bd0b89e7530cd331c277f93d6bdd420103"
Missing separate debuginfo for /usr/lib64/libX11.so.6
Try: zypper install -C "debuginfo(build-id)=bc2bf51620a006d6392286492c766444d7468bf9"
Missing separate debuginfo for /usr/X11R6/lib64/modules/dri/fglrx_dri.so

Program received signal SIGSEGV, Segmentation fault.
0x00007fffeff811a7 in ?? () from /usr/X11R6/lib64/modules/dri/fglrx_dri.so
```
`strace` excerpt:
```
[...]
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f365050, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f365050, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN|POLLOUT}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLOUT}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
writev(5, [{"\234B\2\0\0\0\0\0", 8}, {NULL, 0}, {"", 0}], 3 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 8
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLIN}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
{msg_name(0)=NULL, msg_iov(1)=[{"\1\0\16\0\0\0\0\0\1\10\247c\223\177\0\0\0\0\0\0\0\0\0\0D\5\0\0\0\0\0\0", 4096}], msg_controllen=0, msg_flags=0}, 0) = 32
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f365000, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f365000, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN|POLLOUT}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLOUT}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
writev(5, [{"\234E\2\0\0\0\0\0", 8}, {NULL, 0}, {"", 0}], 3 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 8
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLIN}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
{msg_name(0)=NULL, msg_iov(1)=[{"\1\0\17\0\2\0\0\0\17\0\0\0\24\0\0\0\3\0\0\0\5\0\0\0D\5\0\0\0\0\0\0"..., 4096}], msg_controllen=0, msg_flags=0}, 0) = 40
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f364fe0, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f364fe0, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
geteuid( [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)                               = 1000
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
getuid( [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)                                = 1000
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/usr/X11R6/lib64/modules/dri/fglrx_dri.so", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 6
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
read(6,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
"\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\300C+\0\0\0\0\0"..., 832) = 832
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
fstat(6,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
{st_mode=S_IFREG|0755, st_size=40004512, ...}) = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
mmap(NULL, 42335432, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 6, 0 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 0x7f2c9eb88000
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
mprotect(0x7f2ca0fdb000, 1044480, PROT_NONE [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
mmap(0x7f2ca10da000, 1908736, PROT_READ|PROT_WRITE|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 6, 0x2452000 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 0x7f2ca10da000
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
mmap(0x7f2ca12ac000, 1293512, PROT_READ|PROT_WRITE|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 0x7f2ca12ac000
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
close(6 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)                                = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
openat(AT_FDCWD, "/sys/devices/system/cpu", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 6
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
getdents(6,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
/* 21 entries */, 32768)    = 608
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
getdents(6,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
/* 0 entries */, 32768)     = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
close(6 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)                                = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/home/sven/libgl-shim/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
gettid( [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)                                = 26449
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/home/sven/libgl-shim/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
brk(0x22d6000 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)                          = 0x22d6000
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/etc/X11/atioes.conf", O_RDONLY [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)  = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/proc/26449/cmdline", O_RDONLY [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)   = 6
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
read(6,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
"./redeclipse\0-F\0", 255)      = 16
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
close(6 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)                                = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/etc/X11/egl/atiapfxxES.blb", O_RDONLY [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/etc/X11/atiogl_perfcount.conf", O_RDONLY [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/home/sven/libgl-shim/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/home/sven/libgl-shim/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
gettid( [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)                                = 26449
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
gettid( [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)                                = 26449
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/etc/X11/atiogl.conf", O_RDONLY [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)  = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/dev/ati/card0", O_RDWR [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)          = 6
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/etc/X11/atiogl_perfcount.conf", O_RDONLY [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
readlink("/proc/self/exe",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
"/nix/store/wbiq5zzdzc0d2j3y6g0yf"..., 512) = 87
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/etc/X11/atiogl.conf", O_RDONLY [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)  = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
readlink("/proc/self/exe",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
"/nix/store/wbiq5zzdzc0d2j3y6g0yf"..., 8192) = 87
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
readlink("/proc/self/exe",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
"/nix/store/wbiq5zzdzc0d2j3y6g0yf"..., 8192) = 87
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
brk(0x22f7000 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)                          = 0x22f7000
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN|POLLOUT}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLOUT}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
writev(5, [{"\234\7\3\0\0\0\0\0\4\0\0\0", 12}, {NULL, 0}, {"", 0}], 3 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 12
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLIN}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
{msg_name(0)=NULL, msg_iov(1)=[{"\1\16\20\0L\1\0\0\0\0\0\0\1\0\0\0\0\0\0\0\3\0\0\0\1\0\0\0\0\0\0\0"..., 4096}], msg_controllen=0, msg_flags=0}, 0) = 1360
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f364b50, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f364b50, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN|POLLOUT}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLOUT}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
writev(5, [{"\233\23\3\0\0\0\0\0\2\0\0\0", 12}, {NULL, 0}, {"", 0}], 3 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 12
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLIN}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
{msg_name(0)=NULL, msg_iov(1)=[{"\1\330\21\0\1\0\0\0007v\235a\4\0\0\0p\364\204\1\0\0\0\0\0\0\0\0\0\0\0\0"..., 4096}], msg_controllen=0, msg_flags=0}, 0) = 36
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f3650b0, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f3650b0, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN|POLLOUT}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLOUT}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
writev(5, [{"\233\25\2\0\0\0\0\0", 8}, {NULL, 0}, {"", 0}], 3 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 8
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLIN}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
{msg_name(0)=NULL, msg_iov(1)=[{"\1\330\22\0&\20\0\0005\0\0\0'\0\0\0p\364\204\1\0\0\0\0\0\0\0\0\0\0\0\0"..., 4096}], msg_controllen=0, msg_flags=0}, 0) = 4096
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvfrom(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
"\23\200\0\0000\0\0\0\22\200\0\0\1\0\0\0\4\0\0\0\1\0\0\0\21\200\0\0\1\0\0\0"..., 12472, 0, NULL, NULL) = 12472
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f365100, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f365100, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN|POLLOUT}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLOUT}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
writev(5, [{"\234C\2\0\0\0\0\0", 8}, {NULL, 0}, {"", 0}], 3 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 8
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLIN}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
{msg_name(0)=NULL, msg_iov(1)=[{"\1\372\23\0\3\0\0\0\0\300\235\32\0\0\0\0\t\0\0\0\0\0\0\0mj\221`\223\177\0\0"..., 4096}], msg_controllen=0, msg_flags=0}, 0) = 44
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f3650b0, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f3650b0, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/home/sven/libgl-shim/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/lib/tls/x86_64/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
stat("/lib/tls/x86_64",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f364950) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/lib/tls/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
stat("/lib/tls",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f364950)        = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/lib/x86_64/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
stat("/lib/x86_64",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f364950)     = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/lib/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
stat("/lib",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
{st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/usr/lib/tls/x86_64/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
stat("/usr/lib/tls/x86_64",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f364950) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/usr/lib/tls/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
stat("/usr/lib/tls",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f364950)    = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/usr/lib/x86_64/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
stat("/usr/lib/x86_64",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f364950) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/usr/lib/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 7
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
read(7,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
"\177ELF\1\1\1\0\0\0\0\0\0\0\0\0\3\0\3\0\1\0\0\0\340=\0\0004\0\0\0"..., 832) = 832
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
close(7 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)                                = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
stat("/usr/lib",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
{st_mode=S_IFDIR|0755, st_size=28672, ...}) = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/lib64/tls/x86_64/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
stat("/lib64/tls/x86_64",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f364950) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/lib64/tls/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
stat("/lib64/tls",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f364950)      = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/lib64/x86_64/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
stat("/lib64/x86_64",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f364950)   = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/lib64/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
stat("/lib64",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
{st_mode=S_IFDIR|0755, st_size=12288, ...}) = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/usr/lib64/tls/x86_64/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
stat("/usr/lib64/tls/x86_64",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f364950) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/usr/lib64/tls/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
stat("/usr/lib64/tls",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f364950)  = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/usr/lib64/x86_64/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
stat("/usr/lib64/x86_64",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f364950) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/usr/lib64/libatiuki.so.1", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 7
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
read(7,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
"\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0@Q\0\0\0\0\0\0"..., 832) = 832
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
fstat(7,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
{st_mode=S_IFREG|0755, st_size=152442, ...}) = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
mmap(NULL, 1183208, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 7, 0 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 0x7f2ca8b88000
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
mprotect(0x7f2ca8b98000, 1048576, PROT_NONE [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
mmap(0x7f2ca8c98000, 69632, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 7, 0x10000 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 0x7f2ca8c98000
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
close(7 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)                                = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
semget(0x111442b, 1, IPC_CREAT|IPC_EXCL|0666 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 EEXIST (File exists)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
semget(0x111442b, 1, 0666 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)              = 32769
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
semop(32769, {{0, -1, SEM_UNDO}}, 1 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)    = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/proc/ati/major", O_RDONLY [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)       = 7
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
fstat(7,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
{st_mode=S_IFREG|0444, st_size=0, ...}) = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 0x7f2ca8caa000
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
read(7,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
"250\n", 1024)                  = 4
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
close(7 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)                                = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
munmap(0x7f2ca8caa000, 4096 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)            = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/proc/ati/major", O_RDONLY [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)       = 7
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
fstat(7,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
{st_mode=S_IFREG|0444, st_size=0, ...}) = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 0x7f2ca8caa000
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
read(7,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
"250\n", 1024)                  = 4
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
close(7 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)                                = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
munmap(0x7f2ca8caa000, 4096 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)            = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
geteuid( [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)                               = 1000
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
stat("/dev/ati",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
{st_mode=S_IFDIR|0755, st_size=60, ...}) = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
stat("/dev/ati/card0",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
{st_mode=S_IFCHR|0666, st_rdev=makedev(250, 0), ...}) = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/dev/ati/card0", O_RDWR [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)          = 7
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
semget(0x29110806, 1, IPC_CREAT|IPC_EXCL|0666 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 EEXIST (File exists)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
semget(0x29110806, 1, 0666 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)             = 65538
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
semop(65538, {{0, -1, SEM_UNDO}}, 1 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)    = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
ioctl(7, 0x80046484 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
, 0x7fff1f36501c)    = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
semop(65538, {{0, 1, SEM_UNDO}}, 1 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)     = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
ioctl(7, 0xc0106407 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
, 0x7fff1f365190)    = -1 EINVAL (Invalid argument)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
ioctl(7, 0xc0106401 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
, 0x7fff1f365190)    = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
ioctl(7, 0xc0106401 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
, 0x7fff1f365190)    = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
semop(32769, {{0, 1, SEM_UNDO}}, 1 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)     = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
ioctl(7, 0x80046402 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
, 0x7fff1f36527c)    = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
ioctl(7, 0xc0406400 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
, 0x22e3ea0)         = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
ioctl(7, 0xc0406400 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
, 0x22e3ea0)         = 0
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN|POLLOUT}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLOUT}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
writev(5, [{"\234L\3\0\0\0\0\0p\0\0\0", 12}, {NULL, 0}, {"", 0}], 3 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 12
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLIN}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
{msg_name(0)=NULL, msg_iov(1)=[{"\1\16\24\0\0\0\0\0\1\0\0\0\0\0\0\0\300T\331\1\0\0\0\0i\256_]\223\177\0\0", 4096}], msg_controllen=0, msg_flags=0}, 0) = 32
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f3650b0, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f3650b0, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN|POLLOUT}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLOUT}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
writev(5, [{"\234E\2\0\0\0\0\0", 8}, {NULL, 0}, {"", 0}], 3 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 8
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLIN}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
{msg_name(0)=NULL, msg_iov(1)=[{"\1\16\25\0\2\0\0\0\17\0\0\0\24\0\0\0\3\0\0\0\5\0\0\0i\256_]\223\177\0\0"..., 4096}], msg_controllen=0, msg_flags=0}, 0) = 40
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f365090, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f365090, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN|POLLOUT}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLOUT}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
writev(5, [{"\234K\2\0\0\0\0\0", 8}, {NULL, 0}, {"", 0}], 3 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 8
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLIN}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
{msg_name(0)=NULL, msg_iov(1)=[{"\1\0\26\0\342\5\0\0\0\320\235\32\0\0\0\0\0\0\0\0\0\0\0\20\0<\0\0\210\27\0\0"..., 4096}], msg_controllen=0, msg_flags=0}, 0) = 4096
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvfrom(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
"\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 1960, 0, NULL, NULL) = 1960
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f365090, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f365090, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_SHARED, 7, 0x1a9dc000 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 0x7f2ca8b84000
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN|POLLOUT}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLOUT}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
writev(5, [{"bK\6\0\17\0\0\0", 8}, {"ATIFGLEXTENSION", 15}, {"\0", 1}], 3 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 24
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLIN}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
{msg_name(0)=NULL, msg_iov(1)=[{"\1\0\27\0\0\0\0\0\1\234\0\266\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0", 4096}], msg_controllen=0, msg_flags=0}, 0) = 32
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f364fd0, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f364fd0, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN|POLLOUT}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLOUT}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
writev(5, [{"\234M\2\0\0\0\0\0", 8}, {NULL, 0}, {"", 0}], 3 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 8
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLIN}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
{msg_name(0)=NULL, msg_iov(1)=[{"\1@\30\0b\0\0\0001\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\260X\334\1\0\0\0\0"..., 4096}], msg_controllen=0, msg_flags=0}, 0) = 424
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f3650b0, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f3650b0, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN|POLLOUT}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLOUT}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
writev(5, [{"\234\7\3\0\0\0\0\0p\0\0\0", 12}, {NULL, 0}, {"", 0}], 3 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 12
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
poll([{fd=5, events=POLLIN}], 1, 4294967295 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = 1 ([{fd=5, revents=POLLIN}])
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
{msg_name(0)=NULL, msg_iov(1)=[{"\1\16\31\0L\1\0\0\0\0\0\0\1\0\0\0\0\0\0\0\3\0\0\0\1\0\0\0\0\0\0\0"..., 4096}], msg_controllen=0, msg_flags=0}, 0) = 1360
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f364900, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
recvmsg(5,  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
0x7fff1f364900, 0)           = -1 EAGAIN (Resource temporarily unavailable)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
brk(0x231a000 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)                          = 0x231a000
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/etc/X11/atiogl.conf", O_RDONLY [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)  = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/etc/X11/atiogl_perfcount.conf", O_RDONLY [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
readlink("/proc/self/exe",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
"/nix/store/wbiq5zzdzc0d2j3y6g0yf"..., 512) = 87
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/home/sven/libgl-shim/libatiadlxx.so", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libatiadlxx.so", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133
) = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
open("/etc/X11/atiogl.conf", O_RDONLY [wait(0x857f) = 26449] WIFSTOPPED,sig=133
)  = -1 ENOENT (No such file or directory)
 [wait(0x857f) = 26449] WIFSTOPPED,sig=133
readlink("/proc/self/exe",  [wait(0x857f) = 26449] WIFSTOPPED,sig=133
"/nix/store/wbiq5zzdzc0d2j3y6g0yf"..., 8192) = 87
 [wait(0x0b7f) = 26449] WIFSTOPPED,sig=SIGSEGV
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0x338} ---
 [wait(0x000b) = 26449] WIFSIGNALED,sig=SIGSEGV
+++ killed by SIGSEGV +++
dropped tcb for pid 26449, 0 remain
Segmentation fault
```
