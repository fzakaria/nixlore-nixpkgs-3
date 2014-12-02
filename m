From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: make-bootstrap-tools.nix doesn't work when invoked via nix-build on x86_64
Date: Tue, 02 Dec 2014 10:47:43 +0000
Message-ID: <5203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5203
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Get a recent checkout of nixpkgs master branch
2. cd nixpkgs
3. nix-build -K pkgs/stdenv/linux/make-bootstrap-tools.nix
4. Error output ended as below (x86_64 -- trying with i686 now):

```
gcc -c libc/inet/if_index.c -o libc/inet/if_index.os -include ./include/libc-symbols.h -Wall -Wstrict-prototypes -Wstrict-aliasing -funsigned-char -fno-builtin -fno-asm -std=gnu99 -fno-stack-protector -nostdinc -I./include -I./include -I. -I./libc/sysdeps/linux -I./libc/sysdeps/linux/x86_64  -Os -funit-at-a-time -fmerge-all-constants -fstrict-aliasing -fno-tree-loop-optimize -fno-tree-dominator-opts -fno-strength-reduce -DHAVE_FORCED_UNWIND -I./libpthread/nptl -I./libpthread/nptl -I./libpthread/nptl/sysdeps/unix/sysv/linux/x86_64/ -I./libpthread/nptl/sysdeps/unix/sysv/linux/x86_64 -I./libpthread/nptl/sysdeps/x86_64 -I./libpthread/nptl/sysdeps/x86_64 -I./libpthread/nptl/sysdeps/unix/sysv/linux -I./libpthread/nptl/sysdeps/unix/sysv/linux -I./libpthread/nptl/sysdeps/pthread -I./libpthread/nptl/sysdeps/pthread/bits -I./libpthread/nptl/sysdeps/generic -I./ldso/ldso/x86_64 -I./ldso/include -I./libc/sysdeps/linux/common -I/nix/store/zs52wnpc0xhgsxsbhp8ky1bszm3bq91y-linux-headers-3.12.6/include/ -isystem /nix/store/mnbyj6x8dd6g73cgzcpkya0yh9i5jl72-gcc-4.8.3/lib/gcc/x86_64-unknown-linux-gnu/4.8.3/include-fixed -isystem /nix/store/mnbyj6x8dd6g73cgzcpkya0yh9i5jl72-gcc-4.8.3/lib/gcc/x86_64-unknown-linux-gnu/4.8.3/include -DNDEBUG -D__USE_STDIO_FUTEXES__ -fPIC -DRESOLVER="\"resolv.c\""    -MT libc/inet/if_index.os -MD -MP -MF libc/inet/.if_index.os.dep
[q[pbuilding t-toom32.o
[3sgcc -std=gnu99 -DHAVE_CONFIG_H -I. -I../.. -I../.. -I../../tests    -O2 -pedantic -fomit-frame-pointer -m64 -c t-toom32.c
In file included from /nix/store/zs52wnpc0xhgsxsbhp8ky1bszm3bq91y-linux-headers-3.12.6/include/linux/kernel.h:4:0,
                 from /nix/store/zs52wnpc0xhgsxsbhp8ky1bszm3bq91y-linux-headers-3.12.6/include/linux/netlink.h:4,
                 from /nix/store/zs52wnpc0xhgsxsbhp8ky1bszm3bq91y-linux-headers-3.12.6/include/linux/rtnetlink.h:5,
                 from libc/inet/netlinkaccess.h:27,
                 from libc/inet/if_index.c:37:
/nix/store/zs52wnpc0xhgsxsbhp8ky1bszm3bq91y-linux-headers-3.12.6/include/linux/sysinfo.h:8:2: error: unknown type name '__kernel_long_t'
  __kernel_long_t uptime;  /* Seconds since boot */
  ^
/nix/store/zs52wnpc0xhgsxsbhp8ky1bszm3bq91y-linux-headers-3.12.6/include/linux/sysinfo.h:9:2: error: unknown type name '__kernel_ulong_t'
  __kernel_ulong_t loads[3]; /* 1, 5, and 15 minute load averages */
  ^
/nix/store/zs52wnpc0xhgsxsbhp8ky1bszm3bq91y-linux-headers-3.12.6/include/linux/sysinfo.h:10:2: error: unknown type name '__kernel_ulong_t'
  __kernel_ulong_t totalram; /* Total usable main memory size */
  ^
/nix/store/zs52wnpc0xhgsxsbhp8ky1bszm3bq91y-linux-headers-3.12.6/include/linux/sysinfo.h:11:2: error: unknown type name '__kernel_ulong_t'
  __kernel_ulong_t freeram; /* Available memory size */
  ^
/nix/store/zs52wnpc0xhgsxsbhp8ky1bszm3bq91y-linux-headers-3.12.6/include/linux/sysinfo.h:12:2: error: unknown type name '__kernel_ulong_t'
  __kernel_ulong_t sharedram; /* Amount of shared memory */
  ^
/nix/store/zs52wnpc0xhgsxsbhp8ky1bszm3bq91y-linux-headers-3.12.6/include/linux/sysinfo.h:13:2: error: unknown type name '__kernel_ulong_t'
  __kernel_ulong_t bufferram; /* Memory used by buffers */
  ^
/nix/store/zs52wnpc0xhgsxsbhp8ky1bszm3bq91y-linux-headers-3.12.6/include/linux/sysinfo.h:14:2: error: unknown type name '__kernel_ulong_t'
  __kernel_ulong_t totalswap; /* Total swap space size */
  ^
/nix/store/zs52wnpc0xhgsxsbhp8ky1bszm3bq91y-linux-headers-3.12.6/include/linux/sysinfo.h:15:2: error: unknown type name '__kernel_ulong_t'
  __kernel_ulong_t freeswap; /* swap space still available */
  ^
/nix/store/zs52wnpc0xhgsxsbhp8ky1bszm3bq91y-linux-headers-3.12.6/include/linux/sysinfo.h:18:2: error: unknown type name '__kernel_ulong_t'
  __kernel_ulong_t totalhigh; /* Total high memory size */
  ^
/nix/store/zs52wnpc0xhgsxsbhp8ky1bszm3bq91y-linux-headers-3.12.6/include/linux/sysinfo.h:19:2: error: unknown type name '__kernel_ulong_t'
  __kernel_ulong_t freehigh; /* Available high memory size */
  ^
/nix/store/zs52wnpc0xhgsxsbhp8ky1bszm3bq91y-linux-headers-3.12.6/include/linux/sysinfo.h:21:22: error: '__kernel_ulong_t' undeclared here (not in a function)
  char _f[20-2*sizeof(__kernel_ulong_t)-sizeof(__u32)]; /* Padding: libc5 uses this.. */
                      ^
[q[pbuilding t-toom32
[3s/nix/store/c8lg3m5mr246fvlx6xsrxa0sykv4l9pg-bootstrap-tools/bin/sh ../../libtool --tag=CC   --mode=link gcc -std=gnu99  -O2 -pedantic -fomit-frame-pointer -m64   -o t-toom32 t-toom32.o ../../tests/libtests.la ../../libgmp.la 
make: *** [libc/inet/if_index.os] Error 1
[q[q[qnote: keeping build directory `/tmp/nix-build-uclibc-0.9.33.2.drv-0'
builder for `/nix/store/rkk70pzfg4wch3205hyz3hiksv0pf276-uclibc-0.9.33.2.drv' failed with exit code 2
note: keeping build directory `/tmp/nix-build-ppl-1.0.drv-0'
note: keeping build directory `/tmp/nix-build-gmp-5.1.3.drv-0'
error: build of `/nix/store/rkk70pzfg4wch3205hyz3hiksv0pf276-uclibc-0.9.33.2.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5203
