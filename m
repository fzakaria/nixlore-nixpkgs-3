From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ttyrec fails to start: Out of pty's
Date: Fri, 09 Sep 2016 13:20:31 +0000
Message-ID: <18460.c245910557@nixpkgs.nixlore.dev>
In-Reply-To: <18460@nixpkgs.nixlore.dev>
References: <18460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18460#issuecomment-245910557
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
λ becky ~ → ls -la /dev/ptmx                                                                                                                                                                ~
crw-rw-rw- 1 root tty 5, 2 Sep  9 14:43 /dev/ptmx
```
```
λ becky ~ → strace ttyrec                                                                                                                                                                   ~
execve("/home/fadenb/.nix-profile/bin/ttyrec", ["ttyrec"], [/* 67 vars */]) = 0
brk(NULL)                               = 0xfa6000
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fd9df4c8000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
open("/run/opengl-driver/lib/tls/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib/tls/x86_64", 0x7ffdda3432d0) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver/lib/tls/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib/tls", 0x7ffdda3432d0) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver/lib/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib/x86_64", 0x7ffdda3432d0) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
open("/run/opengl-driver-32/lib/tls/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver-32/lib/tls/x86_64", 0x7ffdda3432d0) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver-32/lib/tls/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver-32/lib/tls", 0x7ffdda3432d0) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver-32/lib/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver-32/lib/x86_64", 0x7ffdda3432d0) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver-32/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver-32/lib", 0x7ffdda3432d0) = -1 ENOENT (No such file or directory)
open("/nix/store/98s2znxww6x7h2ch7cj1w5givahxmdna-glibc-2.23/lib/tls/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/98s2znxww6x7h2ch7cj1w5givahxmdna-glibc-2.23/lib/tls/x86_64", 0x7ffdda3432d0) = -1 ENOENT (No such file or directory)
open("/nix/store/98s2znxww6x7h2ch7cj1w5givahxmdna-glibc-2.23/lib/tls/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/98s2znxww6x7h2ch7cj1w5givahxmdna-glibc-2.23/lib/tls", 0x7ffdda3432d0) = -1 ENOENT (No such file or directory)
open("/nix/store/98s2znxww6x7h2ch7cj1w5givahxmdna-glibc-2.23/lib/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/98s2znxww6x7h2ch7cj1w5givahxmdna-glibc-2.23/lib/x86_64", 0x7ffdda3432d0) = -1 ENOENT (No such file or directory)
open("/nix/store/98s2znxww6x7h2ch7cj1w5givahxmdna-glibc-2.23/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 4
read(4, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\220\10\2\0\0\0\0\0"..., 832) = 832
fstat(4, {st_mode=S_IFREG|0555, st_size=1917472, ...}) = 0
mmap(NULL, 3803616, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 4, 0) = 0x7fd9def06000
mprotect(0x7fd9df09e000, 2093056, PROT_NONE) = 0
mmap(0x7fd9df29d000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x197000) = 0x7fd9df29d000
mmap(0x7fd9df2a3000, 14816, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7fd9df2a3000
close(4)                                = 0
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fd9df4c7000
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fd9df4c6000
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fd9df4c5000
arch_prctl(ARCH_SET_FS, 0x7fd9df4c6700) = 0
mprotect(0x7fd9df29d000, 16384, PROT_READ) = 0
mprotect(0x7fd9df4ca000, 4096, PROT_READ) = 0
brk(NULL)                               = 0xfa6000
brk(0xfc7000)                           = 0xfc7000
open("ttyrecord", O_WRONLY|O_CREAT|O_TRUNC, 0666) = 4
stat("/dev/ptyp0", 0x7ffdda343ab0)      = -1 ENOENT (No such file or directory)
write(2, "Out of pty's\n", 13Out of pty's
)          = 13
kill(0, SIGTERMstrace: Process 13629 detached
 <detached ...>
```
On my system it is trying to access /dev/ptyp0 ?

Being member of the tty group does not seem to make a difference on my system.
