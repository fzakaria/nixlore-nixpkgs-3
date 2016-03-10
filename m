From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_legacy304: fix evaluation on 16.03
Date: Thu, 10 Mar 2016 00:36:32 +0000
Message-ID: <13799.c194589239@nixpkgs.nixlore.dev>
In-Reply-To: <13799@nixpkgs.nixlore.dev>
References: <13799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13799#issuecomment-194589239
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## No longer relevant.

---

@nckx this isn't building on master or 16.03:
```
[grahamc@sc:~/nixpkgs/nixpkgs]$ nix-build . -A linuxPackages.nvidia_x11_legacy304
these derivations will be built:
  /nix/store/wfzkx2l0lfs54mphbn1jsgpfi7mlsjgn-nvidia-x11-304.125-4.4.3.drv
building path(s) ‘/nix/store/psyzf2m1536s1jp5sjz0zv638dp12lk5-nvidia-x11-304.125-4.4.3’
unpacking sources
Creating directory NVIDIA-Linux-x86_64-304.125-no-compat32
Verifying archive integrity... OK
Uncompressing NVIDIA Accelerated Graphics Driver for Linux-x86_64 304.125...................................................................................................................................................
source root is NVIDIA-Linux-x86_64-304.125-no-compat32
setting SOURCE_DATE_EPOCH to timestamp 1417497664 of file NVIDIA-Linux-x86_64-304.125-no-compat32/.manifest
patching sources
applying patch /nix/store/6gg7k6dn0168bf96ri5w8rg8al2sa94v-nvidia-340.76-kernel-4.0.patch
patching file kernel/nv-pat.c
configuring
grep: : No such file or directory
grep: : No such file or directory
no configure script, doing nothing
building
Building linux driver against kernel: /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev
NVIDIA: calling KBUILD...
make -C /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/build KBUILD_SRC=/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source \
-f /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/Makefile modules
test -e include/generated/autoconf.h -a -e include/config/auto.conf || (        \
echo >&2;                           \
echo >&2 "  ERROR: Kernel configuration is invalid.";       \
echo >&2 "         include/generated/autoconf.h or include/config/auto.conf are missing.";\
echo >&2 "         Run 'make oldconfig && make prepare' on kernel src to fix it.";  \
echo >&2 ;                          \
false)
mkdir -p /tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel/.tmp_versions ; rm -f /tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel/.tmp_versions/*
make -f /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/scripts/Makefile.build obj=/tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel
  gcc -Wp,-MD,/tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel/.nv.o.d  -nostdinc -isystem /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/gcc/x86_64-unknown-linux-gnu/4.9.3/include -I/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include -Iarch/x86/include/generated/uapi -Iarch/x86/include/generated  -I/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include -Iinclude -I/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/uapi -Iarch/x86/include/generated/uapi -I/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/uapi -Iinclude/generated/uapi -include /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/kconfig.h   -I/tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel -D__KERNEL__ -Wall -Wundef -Wstrict-prototypes -Wno-trigraphs -fno-strict-aliasing -fno-common -Werror-implicit-function-declaration -Wno-format-security -std=gnu89 -mno-sse -mno-mmx -mno-sse2 -mno-3dnow -mno-avx -m64 -falign-jumps=1 -falign-loops=1 -mno-80387 -mno-fp-ret-in-387 -mpreferred-stack-boundary=3 -mtune=generic -mno-red-zone -mcmodel=kernel -funit-at-a-time -maccumulate-outgoing-args -DCONFIG_AS_CFI=1 -DCONFIG_AS_CFI_SIGNAL_FRAME=1 -DCONFIG_AS_CFI_SECTIONS=1 -DCONFIG_AS_FXSAVEQ=1 -DCONFIG_AS_SSSE3=1 -DCONFIG_AS_CRC32=1 -DCONFIG_AS_AVX=1 -DCONFIG_AS_AVX2=1 -pipe -Wno-sign-compare -fno-asynchronous-unwind-tables -fno-delete-null-pointer-checks -O2 --param=allow-store-data-races=0 -Wframe-larger-than=2048 -fstack-protector -Wno-unused-but-set-variable -fno-omit-frame-pointer -fno-optimize-sibling-calls -fno-var-tracking-assignments -pg -mfentry -DCC_USING_FENTRY -Wdeclaration-after-statement -Wno-pointer-sign -fno-strict-overflow -fconserve-stack -Werror=implicit-int -Werror=strict-prototypes -Werror=date-time -DCC_HAVE_ASM_GOTO   -I/tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel -Wall -MD -Wsign-compare -Wno-cast-qual -Wno-error -D__KERNEL__ -DMODULE -DNVRM -DNV_VERSION_STRING=\"304.125\" -Wno-unused-function -Wuninitialized -mno-red-zone -mcmodel=kernel -UDEBUG -U_DEBUG -DNDEBUG  -DMODULE  -D"KBUILD_STR(s)=#s" -D"KBUILD_BASENAME=KBUILD_STR(nv)"  -D"KBUILD_MODNAME=KBUILD_STR(nvidia)" -c -o /tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel/.tmp_nv.o /tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel/nv.c
In file included from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/uapi/linux/stddef.h:1:0,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/stddef.h:4,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/uapi/linux/posix_types.h:4,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/uapi/linux/types.h:13,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/types.h:5,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/uapi/linux/capability.h:16,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/capability.h:15,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/sched.h:15,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/utsname.h:5,
                 from /tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel/nv-linux.h:40,
                 from /tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel/nv.c:13:
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/asm-generic/qrwlock.h: In function 'queued_write_trylock':
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/asm-generic/qrwlock.h:93:36: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
           cnts, cnts | _QW_LOCKED) == cnts);
                                    ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/compiler.h:165:40: note: in definition of macro 'likely'
 # define likely(x) __builtin_expect(!!(x), 1)
                                        ^
In file included from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/asm/preempt.h:5:0,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/preempt.h:59,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/spinlock.h:50,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/seqlock.h:35,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/time.h:5,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/uapi/linux/timex.h:56,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/timex.h:56,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/sched.h:19,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/utsname.h:5,
                 from /tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel/nv-linux.h:40,
                 from /tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel/nv.c:13:
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-refcount.h: In function 'percpu_ref_get_many':
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/asm/percpu.h:130:31: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
          ((val) == 1 || (val) == -1)) ?  \
                               ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/asm/percpu.h:419:34: note: in expansion of macro 'percpu_add_op'
 #define this_cpu_add_1(pcp, val) percpu_add_op((pcp), val)
                                  ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-defs.h:364:11: note: in expansion of macro 'this_cpu_add_1'
   case 1: stem##1(variable, __VA_ARGS__);break;  \
           ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-defs.h:496:33: note: in expansion of macro '__pcpu_size_call'
 #define this_cpu_add(pcp, val)  __pcpu_size_call(this_cpu_add_, pcp, val)
                                 ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-refcount.h:177:3: note: in expansion of macro 'this_cpu_add'
   this_cpu_add(*percpu_count, nr);
   ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/asm/percpu.h:130:31: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
          ((val) == 1 || (val) == -1)) ?  \
                               ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/asm/percpu.h:420:34: note: in expansion of macro 'percpu_add_op'
 #define this_cpu_add_2(pcp, val) percpu_add_op((pcp), val)
                                  ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-defs.h:365:11: note: in expansion of macro 'this_cpu_add_2'
   case 2: stem##2(variable, __VA_ARGS__);break;  \
           ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-defs.h:496:33: note: in expansion of macro '__pcpu_size_call'
 #define this_cpu_add(pcp, val)  __pcpu_size_call(this_cpu_add_, pcp, val)
                                 ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-refcount.h:177:3: note: in expansion of macro 'this_cpu_add'
   this_cpu_add(*percpu_count, nr);
   ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/asm/percpu.h:130:31: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
          ((val) == 1 || (val) == -1)) ?  \
                               ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/asm/percpu.h:421:34: note: in expansion of macro 'percpu_add_op'
 #define this_cpu_add_4(pcp, val) percpu_add_op((pcp), val)
                                  ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-defs.h:366:11: note: in expansion of macro 'this_cpu_add_4'
   case 4: stem##4(variable, __VA_ARGS__);break;  \
           ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-defs.h:496:33: note: in expansion of macro '__pcpu_size_call'
 #define this_cpu_add(pcp, val)  __pcpu_size_call(this_cpu_add_, pcp, val)
                                 ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-refcount.h:177:3: note: in expansion of macro 'this_cpu_add'
   this_cpu_add(*percpu_count, nr);
   ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/asm/percpu.h:130:31: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
          ((val) == 1 || (val) == -1)) ?  \
                               ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/asm/percpu.h:478:35: note: in expansion of macro 'percpu_add_op'
 #define this_cpu_add_8(pcp, val)  percpu_add_op((pcp), val)
                                   ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-defs.h:367:11: note: in expansion of macro 'this_cpu_add_8'
   case 8: stem##8(variable, __VA_ARGS__);break;  \
           ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-defs.h:496:33: note: in expansion of macro '__pcpu_size_call'
 #define this_cpu_add(pcp, val)  __pcpu_size_call(this_cpu_add_, pcp, val)
                                 ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-refcount.h:177:3: note: in expansion of macro 'this_cpu_add'
   this_cpu_add(*percpu_count, nr);
   ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-refcount.h: In function 'percpu_ref_put_many':
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/asm/percpu.h:130:31: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
          ((val) == 1 || (val) == -1)) ?  \
                               ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/asm/percpu.h:419:34: note: in expansion of macro 'percpu_add_op'
 #define this_cpu_add_1(pcp, val) percpu_add_op((pcp), val)
                                  ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-defs.h:364:11: note: in expansion of macro 'this_cpu_add_1'
   case 1: stem##1(variable, __VA_ARGS__);break;  \
           ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-defs.h:496:33: note: in expansion of macro '__pcpu_size_call'
 #define this_cpu_add(pcp, val)  __pcpu_size_call(this_cpu_add_, pcp, val)
                                 ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-defs.h:506:33: note: in expansion of macro 'this_cpu_add'
 #define this_cpu_sub(pcp, val)  this_cpu_add(pcp, -(typeof(pcp))(val))
                                 ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-refcount.h:276:3: note: in expansion of macro 'this_cpu_sub'
   this_cpu_sub(*percpu_count, nr);
   ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/asm/percpu.h:130:31: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
          ((val) == 1 || (val) == -1)) ?  \
                               ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/asm/percpu.h:420:34: note: in expansion of macro 'percpu_add_op'
 #define this_cpu_add_2(pcp, val) percpu_add_op((pcp), val)
                                  ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-defs.h:365:11: note: in expansion of macro 'this_cpu_add_2'
   case 2: stem##2(variable, __VA_ARGS__);break;  \
           ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-defs.h:496:33: note: in expansion of macro '__pcpu_size_call'
 #define this_cpu_add(pcp, val)  __pcpu_size_call(this_cpu_add_, pcp, val)
                                 ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-defs.h:506:33: note: in expansion of macro 'this_cpu_add'
 #define this_cpu_sub(pcp, val)  this_cpu_add(pcp, -(typeof(pcp))(val))
                                 ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-refcount.h:276:3: note: in expansion of macro 'this_cpu_sub'
   this_cpu_sub(*percpu_count, nr);
   ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/asm/percpu.h:130:31: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
          ((val) == 1 || (val) == -1)) ?  \
                               ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/asm/percpu.h:421:34: note: in expansion of macro 'percpu_add_op'
 #define this_cpu_add_4(pcp, val) percpu_add_op((pcp), val)
                                  ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-defs.h:366:11: note: in expansion of macro 'this_cpu_add_4'
   case 4: stem##4(variable, __VA_ARGS__);break;  \
           ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-defs.h:496:33: note: in expansion of macro '__pcpu_size_call'
 #define this_cpu_add(pcp, val)  __pcpu_size_call(this_cpu_add_, pcp, val)
                                 ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-defs.h:506:33: note: in expansion of macro 'this_cpu_add'
 #define this_cpu_sub(pcp, val)  this_cpu_add(pcp, -(typeof(pcp))(val))
                                 ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-refcount.h:276:3: note: in expansion of macro 'this_cpu_sub'
   this_cpu_sub(*percpu_count, nr);
   ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/asm/percpu.h:130:31: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
          ((val) == 1 || (val) == -1)) ?  \
                               ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/asm/percpu.h:478:35: note: in expansion of macro 'percpu_add_op'
 #define this_cpu_add_8(pcp, val)  percpu_add_op((pcp), val)
                                   ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-defs.h:367:11: note: in expansion of macro 'this_cpu_add_8'
   case 8: stem##8(variable, __VA_ARGS__);break;  \
           ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-defs.h:496:33: note: in expansion of macro '__pcpu_size_call'
 #define this_cpu_add(pcp, val)  __pcpu_size_call(this_cpu_add_, pcp, val)
                                 ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-defs.h:506:33: note: in expansion of macro 'this_cpu_add'
 #define this_cpu_sub(pcp, val)  this_cpu_add(pcp, -(typeof(pcp))(val))
                                 ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/percpu-refcount.h:276:3: note: in expansion of macro 'this_cpu_sub'
   this_cpu_sub(*percpu_count, nr);
   ^
In file included from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/uapi/linux/stddef.h:1:0,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/stddef.h:4,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/uapi/linux/posix_types.h:4,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/uapi/linux/types.h:13,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/types.h:5,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/uapi/linux/capability.h:16,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/capability.h:15,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/sched.h:15,
                 from /nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/utsname.h:5,
                 from /tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel/nv-linux.h:40,
                 from /tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel/nv.c:13:
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/asm/uaccess.h: In function 'copy_from_user':
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/asm/uaccess.h:717:26: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
  if (likely(sz < 0 || sz >= n))
                          ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/compiler.h:165:40: note: in definition of macro 'likely'
 # define likely(x) __builtin_expect(!!(x), 1)
                                        ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/asm/uaccess.h: In function 'copy_to_user':
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/arch/x86/include/asm/uaccess.h:735:26: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
  if (likely(sz < 0 || sz >= n))
                          ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/include/linux/compiler.h:165:40: note: in definition of macro 'likely'
 # define likely(x) __builtin_expect(!!(x), 1)
                                        ^
/tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel/nv.c: In function 'nv_kern_unlocked_ioctl':
/tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel/nv.c:2029:30: error: 'struct file' has no member named 'f_dentry'
     return nv_kern_ioctl(file->f_dentry->d_inode, file, cmd, i_arg);
                              ^
/tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel/nv.c: In function 'nv_kern_compat_ioctl':
/tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel/nv.c:2038:30: error: 'struct file' has no member named 'f_dentry'
     return nv_kern_ioctl(file->f_dentry->d_inode, file, cmd, i_arg);
                              ^
/tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel/nv.c: In function 'nv_kern_unlocked_ioctl':
/tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel/nv.c:2030:1: warning: control reaches end of non-void function [-Wreturn-type]
 }
 ^
/tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel/nv.c: In function 'nv_kern_compat_ioctl':
/tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel/nv.c:2039:1: warning: control reaches end of non-void function [-Wreturn-type]
 }
 ^
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/scripts/Makefile.build:258: recipe for target '/tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel/nv.o' failed
make[4]: *** [/tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel/nv.o] Error 1
/nix/store/9vmax6paxn65s0z7zdplaky5fsgm19gg-linux-4.4.3-dev/lib/modules/4.4.3/source/Makefile:1384: recipe for target '_module_/tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel' failed
make[3]: *** [_module_/tmp/nix-build-nvidia-x11-304.125-4.4.3.drv-0/NVIDIA-Linux-x86_64-304.125-no-compat32/kernel] Error 2
Makefile:146: recipe for target 'sub-make' failed
make[2]: *** [sub-make] Error 2
NVIDIA: left KBUILD.
nvidia.ko failed to build!
Makefile:250: recipe for target 'module' failed
make[1]: *** [module] Error 1
makefile:59: recipe for target 'module' failed
make: *** [module] Error 2
builder for ‘/nix/store/wfzkx2l0lfs54mphbn1jsgpfi7mlsjgn-nvidia-x11-304.125-4.4.3.drv’ failed with exit code 2
error: build of ‘/nix/store/wfzkx2l0lfs54mphbn1jsgpfi7mlsjgn-nvidia-x11-304.125-4.4.3.drv’ failed
```
