From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages.perf does not build
Date: Mon, 01 Jul 2013 20:36:05 +0000
Message-ID: <703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/703
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linuxPackages_latest.perf meanwhile builds. This apparently blocks #702, although the issue predates my patch.

This is the build output (using nix-build -A linuxPackages.perf):

```
these derivations will be built:
  /nix/store/g6q3frznvw7bwhwc8myxyqja2jmq0l5q-perf-linux-3.2.47.drv
building path(s) `/nix/store/il4dhjwv4yygaycm5p1a23jpfr5jaws0-perf-linux-3.2.47'
[pbuilding /nix/store/il4dhjwv4yygaycm5p1a23jpfr5jaws0-perf-linux-3.2.47
[punpacking sources
[3punpacking source archive /nix/store/bgffy7ym6jg7ww10x5gzm8pqcim3qfz2-linux-3.2.47.tar.xz
[qsource root is linux-3.2.47
[q[ppatching sources
[3papplying patch /nix/store/i90hnkc3m1q7fvfd130jcs5gwbxwqbq0-sec_perm-2.6.24.patch
patching file security/security.c
Hunk #1 succeeded at 411 with fuzz 2 (offset 2 lines).
[q[3papplying patch /nix/store/w20nhay4n1lx6yjxnrlrsjmrfgs6js02-cifs-timeout-2.6.38.patch
patching file fs/cifs/transport.c
Hunk #1 succeeded at 176 (offset -6 lines).
[q[q[pconfiguring
/nix/store/3xxyrlzf3bj3mlqw1419j7lyzmpzqx0j-stdenv/setup: line 18: -f: command not found
no configure script, doing nothing
[q[pbuilding
make flags: DESTDIR=/nix/store/il4dhjwv4yygaycm5p1a23jpfr5jaws0-perf-linux-3.2.47    
[pbuilding PERF-VERSION-FILE
[pbuilding kernelversion
[qPERF_VERSION = 3.2.47
[q[pbuilding PERF-VERSION-FILE
[pbuilding kernelversion
[q[q[pbuilding please_set_SHELL_PATH_to_a_more_modern_shell
[q[pbuilding common-cmds.h
    GEN common-cmds.h
[q[pbuilding PERF-CFLAGS
    * new build flags or prefix
[q[pbuilding perf.o
    CC perf.o
[q[pbuilding builtin-annotate.o
    CC builtin-annotate.o
[q[pbuilding builtin-bench.o
    CC builtin-bench.o
[q[pbuilding bench/sched-messaging.o
    CC bench/sched-messaging.o
[q[pbuilding bench/sched-pipe.o
    CC bench/sched-pipe.o
[q[pbuilding bench/mem-memcpy-x86-64-asm.o
    CC bench/mem-memcpy-x86-64-asm.o
[q[pbuilding bench/mem-memcpy.o
    CC bench/mem-memcpy.o
[q[pbuilding builtin-diff.o
    CC builtin-diff.o
[q[pbuilding builtin-evlist.o
    CC builtin-evlist.o
[q[pbuilding builtin-help.o
    CC builtin-help.o
[q[pbuilding builtin-sched.o
    CC builtin-sched.o
builtin-sched.c: In function 'get_cpu_usage_nsec_parent':
builtin-sched.c:396:16: error: storage size of 'ru' isn't known
builtin-sched.c:400:2: error: implicit declaration of function 'getrusage' [-Werror=implicit-function-declaration]
builtin-sched.c:400:2: error: nested extern declaration of 'getrusage' [-Werror=nested-externs]
builtin-sched.c:400:18: error: 'RUSAGE_SELF' undeclared (first use in this function)
builtin-sched.c:400:18: note: each undeclared identifier is reported only once for each function it appears in
builtin-sched.c:396:16: error: unused variable 'ru' [-Werror=unused-variable]
cc1: all warnings being treated as errors
make: *** [builtin-sched.o] Error 1
[q[q[qbuilder for `/nix/store/g6q3frznvw7bwhwc8myxyqja2jmq0l5q-perf-linux-3.2.47.drv' failed with exit code 2
error: build of `/nix/store/g6q3frznvw7bwhwc8myxyqja2jmq0l5q-perf-linux-3.2.47.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/703
