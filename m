From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Android-studio fails with GTKLookAndFeel
Date: Mon, 12 Mar 2018 22:59:21 +0000
Message-ID: <36887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36887
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`android-studio` in `nixpkgs-unstable` channel fails to start with `-Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel`.

Version from `nixos-17.09` channel works fine, however.
Seems to be related to https://github.com/NixOS/nixpkgs/issues/12472

### Steps to reproduce
Set `_JAVA_OPTIONS="-Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel"` and run `android-studio` from unstable channel

## Technical details
`nix-shell -p nix-info --run "nix-info -m"`:
```                 
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.git.1aaca10 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3149.ae0b65aacc6, nixpkgs-18.03pre130569.7a04c2ca296"`
 - channels(rvolosatovs): `""`
 - nixpkgs: `/nix/nixpkgs`
```
Strace:
```c
execve("/home/rvolosatovs/.nix-profile/bin/android-studio", ["android-studio"], 0x7ffd84502000 /* 102 vars */) = 0
brk(NULL)                               = 0x161d000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver/lib/tls/haswell/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib/tls/haswell/x86_64", 0x7ffc37ca6e00) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver/lib/tls/haswell/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib/tls/haswell", 0x7ffc37ca6e00) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver/lib/tls/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib/tls/x86_64", 0x7ffc37ca6e00) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver/lib/tls/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib/tls", 0x7ffc37ca6e00) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver/lib/haswell/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib/haswell/x86_64", 0x7ffc37ca6e00) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver/lib/haswell/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib/haswell", 0x7ffc37ca6e00) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver/lib/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib/x86_64", 0x7ffc37ca6e00) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib", {st_mode=S_IFDIR|0555, st_size=1566, ...}) = 0
openat(AT_FDCWD, "/run/opengl-driver-32/lib/tls/haswell/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver-32/lib/tls/haswell/x86_64", 0x7ffc37ca6e00) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver-32/lib/tls/haswell/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver-32/lib/tls/haswell", 0x7ffc37ca6e00) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver-32/lib/tls/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver-32/lib/tls/x86_64", 0x7ffc37ca6e00) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver-32/lib/tls/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver-32/lib/tls", 0x7ffc37ca6e00) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver-32/lib/haswell/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver-32/lib/haswell/x86_64", 0x7ffc37ca6e00) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver-32/lib/haswell/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver-32/lib/haswell", 0x7ffc37ca6e00) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver-32/lib/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver-32/lib/x86_64", 0x7ffc37ca6e00) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver-32/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver-32/lib", {st_mode=S_IFDIR|0555, st_size=1566, ...}) = 0
openat(AT_FDCWD, "/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/tls/haswell/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/tls/haswell/x86_64", 0x7ffc37ca6e00) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/tls/haswell/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/tls/haswell", 0x7ffc37ca6e00) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/tls/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/tls/x86_64", 0x7ffc37ca6e00) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/tls/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/tls", 0x7ffc37ca6e00) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/haswell/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/haswell/x86_64", 0x7ffc37ca6e00) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/haswell/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/haswell", 0x7ffc37ca6e00) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/x86_64", 0x7ffc37ca6e00) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\16\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=18528, ...}) = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fabc57f0000
mmap(NULL, 2109584, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fabc53ca000
mprotect(0x7fabc53cd000, 2093056, PROT_NONE) = 0
mmap(0x7fabc55cc000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7fabc55cc000
close(3)                                = 0
openat(AT_FDCWD, "/run/opengl-driver/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver-32/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0@\21\2\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=1998936, ...}) = 0
mmap(NULL, 3873024, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fabc5018000
mprotect(0x7fabc51c1000, 2093056, PROT_NONE) = 0
mmap(0x7fabc53c0000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1a8000) = 0x7fabc53c0000
mmap(0x7fabc53c6000, 14592, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fabc53c6000
close(3)                                = 0
mmap(NULL, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fabc57ed000
arch_prctl(ARCH_SET_FS, 0x7fabc57ed740) = 0
mprotect(0x7fabc53c0000, 16384, PROT_READ) = 0
mprotect(0x7fabc55cc000, 4096, PROT_READ) = 0
mprotect(0x6bc000, 8192, PROT_READ)     = 0
mprotect(0x7fabc57f2000, 4096, PROT_READ) = 0
openat(AT_FDCWD, "/dev/tty", O_RDWR|O_NONBLOCK) = 3
close(3)                                = 0
brk(NULL)                               = 0x161d000
brk(0x161e000)                          = 0x161e000
open("/run/current-system/sw/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=113356576, ...}) = 0
mmap(NULL, 113356576, PROT_READ, MAP_PRIVATE, 3, 0) = 0x7fabbe3fd000
close(3)                                = 0
brk(0x161f000)                          = 0x161f000
brk(0x1620000)                          = 0x1620000
getuid()                                = 1000
getgid()                                = 100
geteuid()                               = 1000
getegid()                               = 100
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
ioctl(-1, TIOCGPGRP, 0x7ffc37ca762c)    = -1 EBADF (Bad file descriptor)
brk(0x1621000)                          = 0x1621000
sysinfo({uptime=6275, loads=[77184, 49728, 26688], totalram=8255180800, freeram=762036224, sharedram=633241600, bufferram=294912, totalswap=17179865088, freeswap=17169829888, procs=630, totalhigh=0, freehigh=0, mem_unit=1}) = 0
brk(0x1622000)                          = 0x1622000
rt_sigaction(SIGCHLD, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fabc504c2d0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigaction(SIGCHLD, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fabc504c2d0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fabc504c2d0}, 8) = 0
rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fabc504c2d0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fabc504c2d0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fabc504c2d0}, 8) = 0
rt_sigaction(SIGQUIT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fabc504c2d0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigaction(SIGQUIT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fabc504c2d0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fabc504c2d0}, 8) = 0
rt_sigaction(SIGTSTP, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fabc504c2d0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigaction(SIGTSTP, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fabc504c2d0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fabc504c2d0}, 8) = 0
rt_sigaction(SIGTTIN, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fabc504c2d0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigaction(SIGTTIN, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fabc504c2d0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fabc504c2d0}, 8) = 0
rt_sigaction(SIGTTOU, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fabc504c2d0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
rt_sigaction(SIGTTOU, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fabc504c2d0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fabc504c2d0}, 8) = 0
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
rt_sigaction(SIGQUIT, {sa_handler=SIG_IGN, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fabc504c2d0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fabc504c2d0}, 8) = 0
uname({sysname="Linux", nodename="neon", ...}) = 0
brk(0x1626000)                          = 0x1626000
brk(0x1628000)                          = 0x1628000
brk(0x162a000)                          = 0x162a000
brk(0x162b000)                          = 0x162b000
brk(0x162c000)                          = 0x162c000
brk(0x162d000)                          = 0x162d000
brk(0x162e000)                          = 0x162e000
brk(0x162f000)                          = 0x162f000
brk(0x1630000)                          = 0x1630000
brk(0x1631000)                          = 0x1631000
brk(0x1632000)                          = 0x1632000
brk(0x1633000)                          = 0x1633000
brk(0x1634000)                          = 0x1634000
stat("/home/rvolosatovs", {st_mode=S_IFDIR|0700, st_size=2676, ...}) = 0
stat(".", {st_mode=S_IFDIR|0700, st_size=2676, ...}) = 0
stat("/home", {st_mode=S_IFDIR|0755, st_size=52, ...}) = 0
stat("/home/rvolosatovs", {st_mode=S_IFDIR|0700, st_size=2676, ...}) = 0
stat("/home/rvolosatovs", {st_mode=S_IFDIR|0700, st_size=2676, ...}) = 0
getpid()                                = 2440
open("/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/gconv/gconv-modules.cache", O_RDONLY) = -1 ENOENT (No such file or directory)
brk(0x1635000)                          = 0x1635000
open("/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/gconv/gconv-modules", O_RDONLY|O_CLOEXEC) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=56095, ...}) = 0
brk(0x1637000)                          = 0x1637000
read(3, "# GNU libc iconv configuration.\n"..., 4096) = 4096
brk(0x1638000)                          = 0x1638000
brk(0x1639000)                          = 0x1639000
read(3, "1002//\tJUS_I.B1.002//\nmodule\tJUS"..., 4096) = 4096
brk(0x163a000)                          = 0x163a000
brk(0x163b000)                          = 0x163b000
brk(0x163c000)                          = 0x163c000
brk(0x163d000)                          = 0x163d000
brk(0x163e000)                          = 0x163e000
read(3, "ISO-IR-110//\t\tISO-8859-4//\nalias"..., 4096) = 4096
brk(0x163f000)                          = 0x163f000
brk(0x1640000)                          = 0x1640000
brk(0x1641000)                          = 0x1641000
brk(0x1642000)                          = 0x1642000
read(3, "\t\tISO-8859-14//\nalias\tISO_8859-1"..., 4096) = 4096
brk(0x1643000)                          = 0x1643000
brk(0x1644000)                          = 0x1644000
brk(0x1645000)                          = 0x1645000
brk(0x1646000)                          = 0x1646000
read(3, "IC-ES//\nalias\tEBCDICES//\t\tEBCDIC"..., 4096) = 4096
brk(0x1647000)                          = 0x1647000
brk(0x1648000)                          = 0x1648000
brk(0x1649000)                          = 0x1649000
brk(0x164a000)                          = 0x164a000
brk(0x164b000)                          = 0x164b000
read(3, "DIC-CP-ES//\t\tIBM284//\nalias\tCSIB"..., 4096) = 4096
brk(0x164c000)                          = 0x164c000
brk(0x164d000)                          = 0x164d000
brk(0x164e000)                          = 0x164e000
brk(0x164f000)                          = 0x164f000
brk(0x1650000)                          = 0x1650000
read(3, "//\nalias\tCSIBM864//\t\tIBM864//\nal"..., 4096) = 4096
brk(0x1651000)                          = 0x1651000
brk(0x1652000)                          = 0x1652000
brk(0x1653000)                          = 0x1653000
brk(0x1654000)                          = 0x1654000
brk(0x1655000)                          = 0x1655000
read(3, "BM939//\nmodule\tIBM939//\t\tINTERNA"..., 4096) = 4096
brk(0x1656000)                          = 0x1656000
brk(0x1657000)                          = 0x1657000
brk(0x1658000)                          = 0x1658000
brk(0x1659000)                          = 0x1659000
read(3, "EUC-CN//\nalias\tCN-GB//\t\t\tEUC-CN/"..., 4096) = 4096
brk(0x165a000)                          = 0x165a000
brk(0x165b000)                          = 0x165b000
brk(0x165c000)                          = 0x165c000
brk(0x165d000)                          = 0x165d000
brk(0x165e000)                          = 0x165e000
read(3, "T//\nmodule\tISO-2022-CN-EXT//\tINT"..., 4096) = 4096
brk(0x165f000)                          = 0x165f000
brk(0x1660000)                          = 0x1660000
brk(0x1661000)                          = 0x1661000
brk(0x1662000)                          = 0x1662000
read(3, "//\t\tISO_5428//\nalias\tISO_5428:19"..., 4096) = 4096
brk(0x1663000)                          = 0x1663000
brk(0x1664000)                          = 0x1664000
brk(0x1665000)                          = 0x1665000
brk(0x1666000)                          = 0x1666000
brk(0x1667000)                          = 0x1667000
read(3, "CII-8\t1\n\n#\tfrom\t\t\tto\t\t\tmodule\t\tc"..., 4096) = 4096
brk(0x1668000)                          = 0x1668000
brk(0x1669000)                          = 0x1669000
brk(0x166a000)                          = 0x166a000
brk(0x166b000)                          = 0x166b000
brk(0x166c000)                          = 0x166c000
read(3, "\tfrom\t\t\tto\t\t\tmodule\t\tcost\nalias\t"..., 4096) = 4096
brk(0x166d000)                          = 0x166d000
brk(0x166e000)                          = 0x166e000
brk(0x166f000)                          = 0x166f000
brk(0x1670000)                          = 0x1670000
read(3, "712//\t\tINTERNAL\t\tIBM12712\t\t1\nmod"..., 4096) = 2847
brk(0x1671000)                          = 0x1671000
brk(0x1672000)                          = 0x1672000
brk(0x1673000)                          = 0x1673000
brk(0x1674000)                          = 0x1674000
read(3, "", 4096)                       = 0
close(3)                                = 0
getppid()                               = 2438
getpid()                                = 2440
brk(0x1675000)                          = 0x1675000
getpgrp()                               = 2438
ioctl(2, TIOCGPGRP, [2438])             = 0
rt_sigaction(SIGCHLD, {sa_handler=0x441ad0, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fabc504c2d0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7fabc504c2d0}, 8) = 0
prlimit64(0, RLIMIT_NPROC, NULL, {rlim_cur=30953, rlim_max=30953}) = 0
brk(0x1676000)                          = 0x1676000
brk(0x1677000)                          = 0x1677000
brk(0x1678000)                          = 0x1678000
brk(0x1679000)                          = 0x1679000
brk(0x167a000)                          = 0x167a000
rt_sigprocmask(SIG_BLOCK, NULL, [], 8)  = 0
brk(0x167b000)                          = 0x167b000
openat(AT_FDCWD, "/home/rvolosatovs/.nix-profile/bin/android-studio", O_RDONLY) = 3
stat("/home/rvolosatovs/.nix-profile/bin/android-studio", {st_mode=S_IFREG|0555, st_size=243, ...}) = 0
ioctl(3, TCGETS, 0x7ffc37ca75d0)        = -1 ENOTTY (Inappropriate ioctl for device)
lseek(3, 0, SEEK_CUR)                   = 0
read(3, "#!/nix/store/zqh3l3lyw32q1ayb15b"..., 80) = 80
lseek(3, 0, SEEK_SET)                   = 0
prlimit64(0, RLIMIT_NOFILE, NULL, {rlim_cur=1024, rlim_max=4*1024}) = 0
fcntl(255, F_GETFD)                     = -1 EBADF (Bad file descriptor)
dup2(3, 255)                            = 255
close(3)                                = 0
fcntl(255, F_SETFD, FD_CLOEXEC)         = 0
fcntl(255, F_GETFL)                     = 0x8000 (flags O_RDONLY|O_LARGEFILE)
fstat(255, {st_mode=S_IFREG|0555, st_size=243, ...}) = 0
lseek(255, 0, SEEK_CUR)                 = 0
brk(0x167c000)                          = 0x167c000
read(255, "#!/nix/store/zqh3l3lyw32q1ayb15b"..., 243) = 243
brk(0x167d000)                          = 0x167d000
rt_sigprocmask(SIG_BLOCK, [INT CHLD], [], 8) = 0
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7fabc57eda10) = 2441
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigaction(SIGINT, {sa_handler=0x43e300, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fabc504c2d0}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fabc504c2d0}, 8) = 0
wait4(-1, Picked up _JAVA_OPTIONS: -Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel

Start Failed: Internal Error. Please report to https://code.google.com/p/android/issues

java.lang.reflect.InvocationTargetException
	at sun.reflect.NativeMethodAccessorImpl.invoke0(Native Method)
	at sun.reflect.NativeMethodAccessorImpl.invoke(NativeMethodAccessorImpl.java:62)
	at sun.reflect.DelegatingMethodAccessorImpl.invoke(DelegatingMethodAccessorImpl.java:43)
	at java.lang.reflect.Method.invoke(Method.java:498)
	at com.intellij.ide.Bootstrap.main(Bootstrap.java:39)
	at com.intellij.idea.Main.main(Main.java:86)
Caused by: java.lang.Error: Cannot load com.sun.java.swing.plaf.gtk.GTKLookAndFeel
	at javax.swing.UIManager.initializeDefaultLAF(UIManager.java:1351)
	at javax.swing.UIManager.initialize(UIManager.java:1459)
	at javax.swing.UIManager.maybeInitialize(UIManager.java:1426)
	at javax.swing.UIManager.getLookAndFeel(UIManager.java:492)
	at com.intellij.util.ui.UIUtil.isUnderDarcula(UIUtil.java:1507)
	at com.intellij.ui.JBColor.<clinit>(JBColor.java:34)
	at com.intellij.util.ui.UIUtil.<clinit>(UIUtil.java:272)
	at com.intellij.ide.plugins.PluginManager.start(PluginManager.java:74)
	... 6 more

[{WIFEXITED(s) && WEXITSTATUS(s) == 3}], 0, NULL) = 2441
rt_sigaction(SIGINT, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fabc504c2d0}, {sa_handler=0x43e300, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7fabc504c2d0}, 8) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=2441, si_uid=1000, si_status=3, si_utime=0, si_stime=0} ---
wait4(-1, 0x7ffc37ca6c90, WNOHANG, NULL) = -1 ECHILD (No child processes)
rt_sigreturn({mask=[]})                 = 0
read(255, "", 243)                      = 0
rt_sigprocmask(SIG_BLOCK, [CHLD], [], 8) = 0
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0
exit_group(3)                           = ?
+++ exited with 3 +++
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36887
