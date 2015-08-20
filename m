From: "mwilson-ns" <mwilson-ns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Locale-related error on running gawk
Date: Thu, 20 Aug 2015 15:33:32 +0000
Message-ID: <9371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9371
X-GitHub-Login: mwilson-ns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After doing a system update to my Arch machine, I can no longer run awk (and other things, e.g., perl) because of what look like locale-related issues perhaps due to glibc.

`which awk`:
```
/home/mwilson/.nix-profile/bin/awk
```
`awk`
```
awk: loadlocale.c:130: _nl_intern_locale_data: Assertion `cnt < (sizeof (_nl_value_type_LC_COLLATE) / sizeof (_nl_value_type_LC_COLLATE[0]))' failed.
```
`ldd $(which awk)`:
```
    linux-vdso.so.1 (0x00007fff8dbc5000)
    libdl.so.2 => /nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/libdl.so.2 (0x00007f943dc61000)
    libm.so.6 => /nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/libm.so.6 (0x00007f943d95e000)
    libc.so.6 => /nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/libc.so.6 (0x00007f943d5be000)
    /nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/ld-linux-x86-64.so.2 (0x00007f943de65000)
```
`strace awk`
```
execve("/home/mwilson/.nix-profile/bin/awk", ["awk"], [/* 73 vars */]) = 0
brk(0)                                  = 0x1cd7000
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fab8c93c000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
open("/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/tls/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/tls/x86_64", 0x7ffca8594560) = -1 ENOENT (No such file or directory)
open("/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/tls/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/tls", 0x7ffca8594560) = -1 ENOENT (No such file or directory)
open("/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/x86_64", 0x7ffca8594560) = -1 ENOENT (No such file or directory)
open("/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0p\16\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=18638, ...}) = 0
mmap(NULL, 2109712, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fab8c51a000
mprotect(0x7fab8c51c000, 2097152, PROT_NONE) = 0
mmap(0x7fab8c71c000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7fab8c71c000
close(3)                                = 0
open("/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\360W\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=1127110, ...}) = 0
mmap(NULL, 3154264, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fab8c217000
mprotect(0x7fab8c318000, 2097152, PROT_NONE) = 0
mmap(0x7fab8c518000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x101000) = 0x7fab8c518000
close(3)                                = 0
open("/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\260\n\2\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=1920067, ...}) = 0
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fab8c93b000
mmap(NULL, 3799584, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7fab8be77000
mprotect(0x7fab8c00d000, 2097152, PROT_NONE) = 0
mmap(0x7fab8c20d000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x196000) = 0x7fab8c20d000
mmap(0x7fab8c213000, 14880, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fab8c213000
close(3)                                = 0
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fab8c93a000
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fab8c939000
arch_prctl(ARCH_SET_FS, 0x7fab8c93a700) = 0
mprotect(0x7fab8c20d000, 16384, PROT_READ) = 0
mprotect(0x7fab8c518000, 4096, PROT_READ) = 0
mprotect(0x7fab8c71c000, 4096, PROT_READ) = 0
mprotect(0x7fab8c93e000, 4096, PROT_READ) = 0
brk(0)                                  = 0x1cd7000
brk(0x1cf8000)                          = 0x1cf8000
open("/nix/store/6k9z1sfl7kghmagwd205k3i81pbcw57s-glibc-2.21/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 3
fstat(3, {st_mode=S_IFREG|0644, st_size=1629600, ...}) = 0
mmap(NULL, 1629600, PROT_READ, MAP_PRIVATE, 3, 0) = 0x7fab8c7ab000
close(3)                                = 0
write(2, "awk: loadlocale.c:130: _nl_inter"..., 150awk: loadlocale.c:130: _nl_intern_locale_data: Assertion `cnt < (sizeof (_nl_value_type_LC_COLLATE) / sizeof (_nl_value_type_LC_COLLATE[0]))' failed.
) = 150
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fab8c7aa000
rt_sigprocmask(SIG_UNBLOCK, [ABRT], NULL, 8) = 0
gettid()                                = 12282
tgkill(12282, 12282, SIGABRT)           = 0
--- SIGABRT {si_signo=SIGABRT, si_code=SI_TKILL, si_pid=12282, si_uid=1000} ---
+++ killed by SIGABRT (core dumped) +++
```
OS: arch linux
```
cat /etc/lsb-release                                                                    1 ↵
LSB_VERSION=1.4
DISTRIB_ID=Arch
DISTRIB_RELEASE=rolling
DISTRIB_DESCRIPTION="Arch Linux"
```
```
uname -a                                                                                                                                                                                         127 ↵
Linux octet 4.1.5-1-ARCH #1 SMP PREEMPT Tue Aug 11 15:41:14 CEST 2015 x86_64 GNU/Linux
```
```
nix-env --version                                                                                                                                                                                  1 ↵
nix-env (Nix) 1.9
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9371
