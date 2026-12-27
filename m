From: "yuxqiu" <yuxqiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: opensnitch_ebpf
Date: Sun, 27 Dec 2026 11:13:26 +0000
Message-ID: <608005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608005
X-GitHub-Login: yuxqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227111326.QMxnfYxdWTYJzFhJl82CbvYzOFS1HJJTyJ4FHN85QEI@z>

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Build `boot.kernelPackages.opensnitch-ebpf`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/1c6jzsjbwv121wkvrpgbbnds1pvzhn7q-source
source root is source/ebpf_prog
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/qlkz5ak2g7wlzcqrhnib0fq5giz9gsky-fix-kernel-6.19-build.patch
patching file Makefile
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/bash
ebpf_prog build env:
ARCH           = x86
KERNEL_VER     = 6.18.71
KERNEL_DIR     = /nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source
KERNEL_HEADERS = /nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/build
KERNEL_ARCH    = x86_64
EXTRA_FLAGS    = -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=3 -fcf-protection=full
clang -I. -I/nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/build/arch/x86/include/generated/ -I/nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/build/include -include /nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/kconfig.h -I/nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include -I/nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/uapi -I/nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/generated/uapi -I/nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/arch/x86/include -I/nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/arch/x86/include/generated -I/nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/arch/x86/include/uapi -I/nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/arch/x86/include/generated/uapi -I/nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/tools/testing/selftests/bpf/ -D__KERNEL__ -D__BPF_TRACING__ -Wno-unused-value -Wno-pointer-sign -D__TARGET_ARCH_x86 -Wno-compare-distinct-pointer-types -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=3 -fcf-protection=full -Wunused -Wno-unused-value -Wno-gnu-variable-sized-type-not-at-end -Wno-address-of-packed-member -Wno-tautological-compare -Wno-unknown-warning-option -fno-stack-protector -g -O2 -emit-llvm -c opensnitch-dns.c
In file included from opensnitch-dns.c:23:
In file included from /nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/in.h:19:
In file included from /nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/uapi/linux/in.h:25:
In file included from /nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/socket.h:8:
In file included from /nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/uio.h:9:
In file included from /nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/mm_types.h:8:
In file included from /nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/kref.h:16:
In file included from /nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/spinlock.h:60:
In file included from /nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/thread_info.h:23:
[1m/nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/arch/x86/include/asm/current.h:17:1: [0m[0;1;35mwarning: [0m[1mmultiple identical address spaces specified for type [-Wduplicate-decl-specifier][0m
   17 | DECLARE_PER_CPU_CACHE_HOT([0;34mstruct[0m task_struct * [0;34mconst[0m __percpu_seg_override,[0m
      | [0;1;32m^
[0m[1m/nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/percpu-defs.h:124:2: [0m[0;1;36mnote: [0mexpanded from macro 'DECLARE_PER_CPU_CACHE_HOT'[0m
  124 |         DECLARE_PER_CPU_SECTION(type, name, [0;32m"..hot.."[0m #name)[0m
      | [0;1;32m        ^
[0m[1m/nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/percpu-defs.h:100:9: [0m[0;1;36mnote: [0mexpanded from macro 'DECLARE_PER_CPU_SECTION'[0m
  100 |         [0;34mextern[0m __PCPU_ATTRS(sec) [0;34m__typeof__[0m(type) name[0m
      | [0;1;32m               ^
[0m[1m/nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/percpu-defs.h:48:2: [0m[0;1;36mnote: [0mexpanded from macro '__PCPU_ATTRS'[0m
   48 |         __percpu [0;34m__attribute__[0m((section(PER_CPU_BASE_SECTION sec)))     \[0m
      | [0;1;32m        ^
[0m[0m[0;1;36mnote: [0m(skipping 4 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)[0m
[1m/nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/args.h:25:24: [0m[0;1;36mnote: [0mexpanded from macro '__CONCAT'[0m
   25 | #define __CONCAT(a, b) a ## b[0m
      | [0;1;32m                       ^
[0m[1m<scratch space>:57:1: [0m[0;1;36mnote: [0mexpanded from here[0m
   57 | __seg_gs[0m
      | [0;1;32m^
[0m[1m<built-in>:380:33: [0m[0;1;36mnote: [0mexpanded from macro '__seg_gs'[0m
  380 | #define __seg_gs [0;34m__attribute__[0m((address_space([0;32m256[0m)))[0m
      | [0;1;32m                                ^
[0mIn file included from opensnitch-dns.c:23:
In file included from /nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/in.h:19:
In file included from /nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/uapi/linux/in.h:25:
In file included from /nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/socket.h:8:
In file included from /nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/uio.h:9:
In file included from /nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/mm_types.h:8:
In file included from /nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/kref.h:16:
In file included from /nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/spinlock.h:60:
In file included from /nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/thread_info.h:60:
In file included from /nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/arch/x86/include/asm/thread_info.h:59:
In file included from /nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/arch/x86/include/asm/cpufeature.h:5:
[1m/nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/arch/x86/include/asm/processor.h:427:1: [0m[0;1;35mwarning: [0m[1mmultiple identical address spaces specified for type [-Wduplicate-decl-specifier][0m
  427 | DECLARE_PER_CPU_CACHE_HOT([0;34mconst[0m [0;34munsigned[0m [0;34mlong[0m __percpu_seg_override,[0m
      | [0;1;32m^
[0m[1m/nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/percpu-defs.h:124:2: [0m[0;1;36mnote: [0mexpanded from macro 'DECLARE_PER_CPU_CACHE_HOT'[0m
  124 |         DECLARE_PER_CPU_SECTION(type, name, [0;32m"..hot.."[0m #name)[0m
      | [0;1;32m        ^
[0m[1m/nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/percpu-defs.h:100:9: [0m[0;1;36mnote: [0mexpanded from macro 'DECLARE_PER_CPU_SECTION'[0m
  100 |         [0;34mextern[0m __PCPU_ATTRS(sec) [0;34m__typeof__[0m(type) name[0m
      | [0;1;32m               ^
[0m[1m/nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/percpu-defs.h:48:2: [0m[0;1;36mnote: [0mexpanded from macro '__PCPU_ATTRS'[0m
   48 |         __percpu [0;34m__attribute__[0m((section(PER_CPU_BASE_SECTION sec)))     \[0m
      | [0;1;32m        ^
[0m[0m[0;1;36mnote: [0m(skipping 4 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)[0m
[1m/nix/store/qgiafvn008fnghw0qzdrch142q65hbbz-linux-6.18.71-dev/lib/modules/6.18.71/source/include/linux/args.h:25:24: [0m[0;1;36mnote: [0mexpanded from macro '__CONCAT'[0m
   25 | #define __CONCAT(a, b) a ## b[0m
      | [0;1;32m                       ^
[0m[1m<scratch space>:125:1: [0m[0;1;36mnote: [0mexpanded from here[0m
  125 | __seg_gs[0m
      | [0;1;32m^
[0m[1m<built-in>:380:33: [0m[0;1;36mnote: [0mexpanded from macro '__seg_gs'[0m
  380 | #define __seg_gs [0;34m__attribute__[0m((address_space([0;32m256[0m)))[0m
      | [0;1;32m                                ^
[0m2 warnings generated.
llc -march=bpf -mcpu=generic -filetype=obj -o opensnitch-dns.o opensnitch-dns.bc
LLVM ERROR: Can't create a MachineFunction using a Module with a Target-incompatible DataLayout attached
  Target DataLayout: e-m:e-p:64:64-i64:64-i128:128-n32:64-S128
  Module DataLayout: e-m:e-p270:32:32-p271:32:32-p272:64:64-p:64:64-i64:64-i128:128-n32:64-S128

PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace and instructions to reproduce the bug.
Stack dump:
0.	Program arguments: llc -march=bpf -mcpu=generic -filetype=obj -o opensnitch-dns.o opensnitch-dns.bc
1.	Running pass 'Function Pass Manager' on module 'opensnitch-dns.bc'.
2.	Running pass 'BPF DAG->DAG Pattern Instruction Selection' on function '@uretprobe__gethostbyname'
 #0 0x00007fffedac55c2 llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) (/nix/store/d120s4vdan0x8y09218j8axc5rf9nh8k-llvm-23.1.7-lib/lib/libLLVM.so.23.1+0xcc55c2)
 #1 0x00007fffedac1e67 SignalHandler(int, siginfo_t*, void*) (/nix/store/d120s4vdan0x8y09218j8axc5rf9nh8k-llvm-23.1.7-lib/lib/libLLVM.so.23.1+0xcc1e67)
 #2 0x00007fffec6429f0 __restore_rt (/nix/store/q4ncxd1d509cmav0w39vfsavxq85ljrl-glibc-2.44-94/lib/libc.so.6+0x429f0)
 #3 0x00007fffec6a186c __pthread_kill_implementation (/nix/store/q4ncxd1d509cmav0w39vfsavxq85ljrl-glibc-2.44-94/lib/libc.so.6+0xa186c)
 #4 0x00007fffec6428be gsignal (/nix/store/q4ncxd1d509cmav0w39vfsavxq85ljrl-glibc-2.44-94/lib/libc.so.6+0x428be)
 #5 0x00007fffec62943f abort (/nix/store/q4ncxd1d509cmav0w39vfsavxq85ljrl-glibc-2.44-94/lib/libc.so.6+0x2943f)
 #6 0x00007fffed732eb3 llvm::report_fatal_error(llvm::Twine const&, bool) (.cold) (/nix/store/d120s4vdan0x8y09218j8axc5rf9nh8k-llvm-23.1.7-lib/lib/libLLVM.so.23.1+0x932eb3)
 #7 0x00007fffee1018a1 llvm::MachineFunction::init() (/nix/store/d120s4vdan0x8y09218j8axc5rf9nh8k-llvm-23.1.7-lib/lib/libLLVM.so.23.1+0x13018a1)
 #8 0x00007fffee14040f llvm::MachineModuleInfo::getOrCreateMachineFunction(llvm::Function&) (/nix/store/d120s4vdan0x8y09218j8axc5rf9nh8k-llvm-23.1.7-lib/lib/libLLVM.so.23.1+0x134040f)
 #9 0x00007fffee102f60 llvm::MachineFunctionPass::runOnFunction(llvm::Function&) (/nix/store/d120s4vdan0x8y09218j8axc5rf9nh8k-llvm-23.1.7-lib/lib/libLLVM.so.23.1+0x1302f60)
#10 0x00007fffedcce8a3 llvm::FPPassManager::runOnFunction(llvm::Function&) (/nix/store/d120s4vdan0x8y09218j8axc5rf9nh8k-llvm-23.1.7-lib/lib/libLLVM.so.23.1+0xece8a3)
#11 0x00007fffedccf785 (anonymous namespace)::MPPassManager::runOnModule(llvm::Module&) (/nix/store/d120s4vdan0x8y09218j8axc5rf9nh8k-llvm-23.1.7-lib/lib/libLLVM.so.23.1+0xecf785)
#12 0x00007fffedcd0462 llvm::legacy::PassManagerImpl::run(llvm::Module&) (/nix/store/d120s4vdan0x8y09218j8axc5rf9nh8k-llvm-23.1.7-lib/lib/libLLVM.so.23.1+0xed0462)
#13 0x0000555555578290 compileModule(char**, llvm::SmallVectorImpl<llvm::PassPlugin>&, llvm::LLVMContext&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char>>&) (/nix/store/wpysjbj5anwnwfilxjv40zzyyf2820q2-llvm-23.1.7/bin/llc+0x24290)
#14 0x00005555555697df main (/nix/store/wpysjbj5anwnwfilxjv40zzyyf2820q2-llvm-23.1.7/bin/llc+0x157df)
#15 0x00007fffec62b391 __libc_start_call_main (/nix/store/q4ncxd1d509cmav0w39vfsavxq85ljrl-glibc-2.44-94/lib/libc.so.6+0x2b391)
#16 0x00007fffec62b4a8 __libc_start_main@GLIBC_2.2.5 (/nix/store/q4ncxd1d509cmav0w39vfsavxq85ljrl-glibc-2.44-94/lib/libc.so.6+0x2b4a8)
#17 0x000055555556aee5 _start (/nix/store/wpysjbj5anwnwfilxjv40zzyyf2820q2-llvm-23.1.7/bin/llc+0x16ee5)
make: *** [Makefile:101: opensnitch-dns.o] Aborted (core dumped)
rm opensnitch-dns.bc
```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.68, NixOS, 27.05 (Axolotl), 27.05.20261217.1e69be9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/pha443h90acp9ffp9qcgy62rn7irffjr-source`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608005
