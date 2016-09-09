From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ttyrec fails to start: Out of pty's
Date: Fri, 09 Sep 2016 12:39:39 +0000
Message-ID: <18460.c245901289@nixpkgs.nixlore.dev>
In-Reply-To: <18460@nixpkgs.nixlore.dev>
References: <18460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18460#issuecomment-245901289
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ strace ttyrec
execve("/home/zimbatm/.nix-profile/bin/ttyrec", ["ttyrec"], [/* 103 vars */]) = 0
brk(NULL)                               = 0x16fd000
mmap(NULL, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7efffd3df000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
open("/run/opengl-driver/lib/tls/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib/tls/x86_64", 0x7ffdb6710e90) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver/lib/tls/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib/tls", 0x7ffdb6710e90) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver/lib/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib/x86_64", 0x7ffdb6710e90) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
open("/run/opengl-driver-32/lib/tls/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver-32/lib/tls/x86_64", 0x7ffdb6710e90) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver-32/lib/tls/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver-32/lib/tls", 0x7ffdb6710e90) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver-32/lib/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver-32/lib/x86_64", 0x7ffdb6710e90) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver-32/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver-32/lib", 0x7ffdb6710e90) = -1 ENOENT (No such file or directory)
open("/nix/store/y5js9j7zgrmz4j2dqcy0nvaqyk3izbv7-glibc-2.24/lib/tls/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/y5js9j7zgrmz4j2dqcy0nvaqyk3izbv7-glibc-2.24/lib/tls/x86_64", 0x7ffdb6710e90) = -1 ENOENT (No such file or directory)
open("/nix/store/y5js9j7zgrmz4j2dqcy0nvaqyk3izbv7-glibc-2.24/lib/tls/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/y5js9j7zgrmz4j2dqcy0nvaqyk3izbv7-glibc-2.24/lib/tls", 0x7ffdb6710e90) = -1 ENOENT (No such file or directory)
open("/nix/store/y5js9j7zgrmz4j2dqcy0nvaqyk3izbv7-glibc-2.24/lib/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/y5js9j7zgrmz4j2dqcy0nvaqyk3izbv7-glibc-2.24/lib/x86_64", 0x7ffdb6710e90) = -1 ENOENT (No such file or directory)
open("/nix/store/y5js9j7zgrmz4j2dqcy0nvaqyk3izbv7-glibc-2.24/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\4\2\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=1908040, ...}) = 0
mmap(NULL, 3791104, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7efffce22000
mprotect(0x7efffcfb7000, 2093056, PROT_NONE) = 0
mmap(0x7efffd1b6000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x194000) = 0x7efffd1b6000
mmap(0x7efffd1bc000, 14592, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7efffd1bc000
close(3)                                = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7efffd3dd000
arch_prctl(ARCH_SET_FS, 0x7efffd3dd700) = 0
mprotect(0x7efffd1b6000, 16384, PROT_READ) = 0
mprotect(0x602000, 4096, PROT_READ)     = 0
mprotect(0x7efffd3e2000, 4096, PROT_READ) = 0
brk(NULL)                               = 0x16fd000
brk(0x171e000)                          = 0x171e000
open("ttyrecord", O_WRONLY|O_CREAT|O_TRUNC, 0666) = 3
ioctl(0, TCGETS, {B38400 opost isig icanon echo ...}) = 0
ioctl(0, TIOCGWINSZ, {ws_row=69, ws_col=119, ws_xpixel=0, ws_ypixel=0}) = 0
open("/dev/ptmx", O_RDWR)               = 4
ioctl(0, SNDCTL_TMR_CONTINUE or TCSETSF, {B38400 opost -isig -icanon -echo ...}) = 0
                                                                                    rt_sigaction(SIGCHLD, {0x401850, [CHLD], SA_RESTORER|SA_RESTART, 0x7efffce55240}, {SIG_DFL, [], 0}, 8) = 0
                                                                       clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7efffd3dd9d0) = 7113
                                                                  close(3)                                = 0
                                                                                                             read(0, open(fd, O_RDWR): Bad address
                           0x7ffdb670f710, 8192)           = ? ERESTARTSYS (To be restarted if SA_RESTART is set)
                                                                                                                 --- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=7113, si_uid=1000, si_status=0, si_utime=0, si_stime=0} ---
                                                                                                               wait4(-1, [{WIFEXITED(s) && WEXITSTATUS(s) == 0}], WNOHANG, NULL) = 7113
                                                                wait4(-1, 0x7ffdb670f054, WNOHANG, NULL) = -1 ECHILD (No child processes)
                  ioctl(0, SNDCTL_TMR_CONTINUE or TCSETSF, {B38400 opost isig icanon echo ...}) = 0
exit_group(0)                           = ?
+++ exited with 0 +++
```
