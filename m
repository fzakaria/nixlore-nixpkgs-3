From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcsh: 6.18.01 -> 6.19.00
Date: Mon, 11 Apr 2016 13:12:29 +0000
Message-ID: <14583.c208332995@nixpkgs.nixlore.dev>
In-Reply-To: <14583@nixpkgs.nixlore.dev>
References: <14583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14583#issuecomment-208332995
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an strace log (doesn't seem like it's doing anything at all):

``` strace
8007  execve("./result/bin/tcsh", ["./result/bin/tcsh"], [/* 61 vars */]) = 0
8007  brk(NULL)                         = 0x121e000
8007  mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f62fbb39000
8007  access("/etc/ld-nix.so.preload", R_OK) = -1 ENOENT (No such file or directory)
8007  open("/run/opengl-driver/lib/tls/x86_64/libncursesw.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
8007  stat("/run/opengl-driver/lib/tls/x86_64", 0x7fffff63ee00) = -1 ENOENT (No such file or directory)
8007  open("/run/opengl-driver/lib/tls/libncursesw.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
8007  stat("/run/opengl-driver/lib/tls", 0x7fffff63ee00) = -1 ENOENT (No such file or directory)
8007  open("/run/opengl-driver/lib/x86_64/libncursesw.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
8007  stat("/run/opengl-driver/lib/x86_64", 0x7fffff63ee00) = -1 ENOENT (No such file or directory)
8007  open("/run/opengl-driver/lib/libncursesw.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
8007  stat("/run/opengl-driver/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
8007  open("/run/opengl-driver-32/lib/tls/x86_64/libncursesw.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
8007  stat("/run/opengl-driver-32/lib/tls/x86_64", 0x7fffff63ee00) = -1 ENOENT (No such file or directory)
8007  open("/run/opengl-driver-32/lib/tls/libncursesw.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
8007  stat("/run/opengl-driver-32/lib/tls", 0x7fffff63ee00) = -1 ENOENT (No such file or directory)
8007  open("/run/opengl-driver-32/lib/x86_64/libncursesw.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
8007  stat("/run/opengl-driver-32/lib/x86_64", 0x7fffff63ee00) = -1 ENOENT (No such file or directory)
8007  open("/run/opengl-driver-32/lib/libncursesw.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
8007  stat("/run/opengl-driver-32/lib", 0x7fffff63ee00) = -1 ENOENT (No such file or directory)
8007  open("/nix/store/slbqlh3pgjbln0767lnlqy0i0gi3lxza-ncurses-5.9/lib/tls/x86_64/libncursesw.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
8007  stat("/nix/store/slbqlh3pgjbln0767lnlqy0i0gi3lxza-ncurses-5.9/lib/tls/x86_64", 0x7fffff63ee00) = -1 ENOENT (No such file or directory)
8007  open("/nix/store/slbqlh3pgjbln0767lnlqy0i0gi3lxza-ncurses-5.9/lib/tls/libncursesw.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
8007  stat("/nix/store/slbqlh3pgjbln0767lnlqy0i0gi3lxza-ncurses-5.9/lib/tls", 0x7fffff63ee00) = -1 ENOENT (No such file or directory)
8007  open("/nix/store/slbqlh3pgjbln0767lnlqy0i0gi3lxza-ncurses-5.9/lib/x86_64/libncursesw.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
8007  stat("/nix/store/slbqlh3pgjbln0767lnlqy0i0gi3lxza-ncurses-5.9/lib/x86_64", 0x7fffff63ee00) = -1 ENOENT (No such file or directory)
8007  open("/nix/store/slbqlh3pgjbln0767lnlqy0i0gi3lxza-ncurses-5.9/lib/libncursesw.so.5", O_RDONLY|O_CLOEXEC) = 4
8007  read(4, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\340G\1\0\0\0\0\0"..., 832) = 832
8007  fstat(4, {st_mode=S_IFREG|0555, st_size=453656, ...}) = 0
8007  mmap(NULL, 2514064, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 4, 0) = 0x7f62fb6b3000
8007  mprotect(0x7f62fb714000, 2097152, PROT_NONE) = 0
8007  mmap(0x7f62fb914000, 20480, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x61000) = 0x7f62fb914000
8007  close(4)                          = 0
8007  open("/run/opengl-driver/lib/libcrypt.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
8007  open("/nix/store/slbqlh3pgjbln0767lnlqy0i0gi3lxza-ncurses-5.9/lib/libcrypt.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
8007  open("/nix/store/jxw13b5pnsy7k0pnpb1dbl1xhpm6iax3-glibc-2.23/lib/tls/x86_64/libcrypt.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
8007  stat("/nix/store/jxw13b5pnsy7k0pnpb1dbl1xhpm6iax3-glibc-2.23/lib/tls/x86_64", 0x7fffff63edd0) = -1 ENOENT (No such file or directory)
8007  open("/nix/store/jxw13b5pnsy7k0pnpb1dbl1xhpm6iax3-glibc-2.23/lib/tls/libcrypt.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
8007  stat("/nix/store/jxw13b5pnsy7k0pnpb1dbl1xhpm6iax3-glibc-2.23/lib/tls", 0x7fffff63edd0) = -1 ENOENT (No such file or directory)
8007  open("/nix/store/jxw13b5pnsy7k0pnpb1dbl1xhpm6iax3-glibc-2.23/lib/x86_64/libcrypt.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
8007  stat("/nix/store/jxw13b5pnsy7k0pnpb1dbl1xhpm6iax3-glibc-2.23/lib/x86_64", 0x7fffff63edd0) = -1 ENOENT (No such file or directory)
8007  open("/nix/store/jxw13b5pnsy7k0pnpb1dbl1xhpm6iax3-glibc-2.23/lib/libcrypt.so.1", O_RDONLY|O_CLOEXEC) = 4
8007  read(4, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\200\v\0\0\0\0\0\0"..., 832) = 832
8007  fstat(4, {st_mode=S_IFREG|0555, st_size=57328, ...}) = 0
8007  mmap(NULL, 2335200, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 4, 0) = 0x7f62fb478000
8007  mprotect(0x7f62fb484000, 2093056, PROT_NONE) = 0
8007  mmap(0x7f62fb683000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0xb000) = 0x7f62fb683000
8007  mmap(0x7f62fb685000, 184800, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f62fb685000
8007  close(4)                          = 0
8007  open("/run/opengl-driver/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
8007  open("/nix/store/slbqlh3pgjbln0767lnlqy0i0gi3lxza-ncurses-5.9/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
8007  open("/nix/store/jxw13b5pnsy7k0pnpb1dbl1xhpm6iax3-glibc-2.23/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 4
8007  read(4, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\200\t\2\0\0\0\0\0"..., 832) = 832
8007  fstat(4, {st_mode=S_IFREG|0555, st_size=1905592, ...}) = 0
8007  mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f62fbb38000
8007  mmap(NULL, 3791328, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 4, 0) = 0x7f62fb0da000
8007  mprotect(0x7f62fb26e000, 2097152, PROT_NONE) = 0
8007  mmap(0x7f62fb46e000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x194000) = 0x7f62fb46e000
8007  mmap(0x7f62fb474000, 14816, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f62fb474000
8007  close(4)                          = 0
8007  mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f62fbb37000
8007  mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f62fbb36000
8007  arch_prctl(ARCH_SET_FS, 0x7f62fbb37700) = 0
8007  mprotect(0x7f62fb46e000, 16384, PROT_READ) = 0
8007  mprotect(0x7f62fb683000, 4096, PROT_READ) = 0
8007  mprotect(0x7f62fbb3b000, 4096, PROT_READ) = 0
8007  brk(NULL)                         = 0x121e000
8007  brk(0x121e800)                    = 0x121e800
8007  open("/run/current-system/sw/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 4
8007  fstat(4, {st_mode=S_IFREG|0444, st_size=110513984, ...}) = 0
8007  mmap(NULL, 110513984, PROT_READ, MAP_PRIVATE, 4, 0) = 0x7f62f4775000
8007  close(4)                          = 0
8007  brk(0x121f000)                    = 0x121f000
8007  brk(0x121f800)                    = 0x121f800
8007  brk(0x1220000)                    = 0x1220000
8007  brk(0x1220800)                    = 0x1220800
8007  --- SIGINT {si_signo=SIGINT, si_code=SI_KERNEL} ---
8007  +++ killed by SIGINT +++
```
