From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd eats 100% of a single core
Date: Mon, 24 Aug 2015 20:26:48 +0000
Message-ID: <9429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9429
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seen in Nixpkgs `master` as of Aug 24.

Systemd eats 100% of a single core on my laptop.

`strace -p 1` yields a very high-frequency pattern:

```
[50 entries more]
kill(17608, SIG_0)                      = 0
kill(17610, SIG_0)                      = 0
kill(17612, SIG_0)                      = 0
open("/sys/fs/cgroup/systemd/user.slice/user-1000.slice/session-1.scope/cgroup.procs", O_RDONLY|O_CLOEXEC) = 15
fstat(15, {st_mode=S_IFREG|0644, st_size=0, ...}) = 0
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f32053fd000
read(15, "619\n742\n804\n821\n822\n835\n849\n880\n"..., 4096) = 394
read(15, "", 4096)                      = 0
openat(AT_FDCWD, "/sys/fs/cgroup/systemd/user.slice/user-1000.slice/session-1.scope", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = 19
getdents(19, /* 6 entries */, 32768)    = 200
getdents(19, /* 0 entries */, 32768)    = 0
close(15)                               = 0
munmap(0x7f32053fd000, 4096)            = 0
close(19)                               = 0
waitid(P_PID, 17606, {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=17606, si_uid=1000, si_status=0, si_utime=0, si_stime=0}, WEXITED, NULL) = 0
waitid(P_ALL, 0, {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=17608, si_uid=1000, si_status=0, si_utime=0, si_stime=0}, WNOHANG|WEXITED|WNOWAIT, NULL) = 0
open("/proc/17608/comm", O_RDONLY|O_CLOEXEC) = 15
fstat(15, {st_mode=S_IFREG|0644, st_size=0, ...}) = 0
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f32053fd000
read(15, "ir\n", 1024)                  = 3
close(15)                               = 0
munmap(0x7f32053fd000, 4096)            = 0
open("/proc/17608/cgroup", O_RDONLY|O_CLOEXEC) = 15
fstat(15, {st_mode=S_IFREG|0444, st_size=0, ...}) = 0
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f32053fd000
read(15, "8:blkio:/\n7:net_cls:/\n6:freezer:"..., 1024) = 101
close(15)                               = 0
munmap(0x7f32053fd000, 4096)            = 0
kill(619, SIG_0)                        = 0
kill(804, SIG_0)                        = 0
kill(821, SIG_0)                        = 0
kill(822, SIG_0)                        = 0
[50 entries more]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9429
