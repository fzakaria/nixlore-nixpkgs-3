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
error: Cannot build '/nix/store/qy6c933p4mcqbyhrhlpzszwyrcs4i76q-opensnitch_ebpf-1.8.0-6.18.71.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/5f8r3b2aljaccymsvcl1l2849lq4awng-opensnitch_ebpf-1.8.0-6.18.71
       Last 25 log lines:
       > PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace and instructions to reproduce the bug.
       > Stack dump:
       > 0.     Program arguments: llc -march=bpf -mcpu=generic -filetype=obj -o opensnitch-dns.o opensnitch-dns.bc
       > 1.     Running pass 'Function Pass Manager' on module 'opensnitch-dns.bc'.
       > 2.     Running pass 'BPF DAG->DAG Pattern Instruction Selection' on function '@uretprobe__gethostbyname'
       >  #0 0x00007fffedac55c2 llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) (/nix/store/d120s4vdan0x8y09218j8axc5rf9nh8k-llvm-23.1.7-lib/lib/libLLVM.so.23.1+0xcc55c2)
       >  #1 0x00007fffedac1e67 SignalHandler(int, siginfo_t*, void*) (/nix/store/d120s4vdan0x8y09218j8axc5rf9nh8k-llvm-23.1.7-lib/lib/libLLVM.so.23.1+0xcc1e67)
       >  #2 0x00007fffec6429f0 __restore_rt (/nix/store/q4ncxd1d509cmav0w39vfsavxq85ljrl-glibc-2.44-94/lib/libc.so.6+0x429f0)
       >  #3 0x00007fffec6a186c __pthread_kill_implementation (/nix/store/q4ncxd1d509cmav0w39vfsavxq85ljrl-glibc-2.44-94/lib/libc.so.6+0xa186c)
       >  #4 0x00007fffec6428be gsignal (/nix/store/q4ncxd1d509cmav0w39vfsavxq85ljrl-glibc-2.44-94/lib/libc.so.6+0x428be)
       >  #5 0x00007fffec62943f abort (/nix/store/q4ncxd1d509cmav0w39vfsavxq85ljrl-glibc-2.44-94/lib/libc.so.6+0x2943f)
       >  #6 0x00007fffed732eb3 llvm::report_fatal_error(llvm::Twine const&, bool) (.cold) (/nix/store/d120s4vdan0x8y09218j8axc5rf9nh8k-llvm-23.1.7-lib/lib/libLLVM.so.23.1+0x932eb3)
       >  #7 0x00007fffee1018a1 llvm::MachineFunction::init() (/nix/store/d120s4vdan0x8y09218j8axc5rf9nh8k-llvm-23.1.7-lib/lib/libLLVM.so.23.1+0x13018a1)
       >  #8 0x00007fffee14040f llvm::MachineModuleInfo::getOrCreateMachineFunction(llvm::Function&) (/nix/store/d120s4vdan0x8y09218j8axc5rf9nh8k-llvm-23.1.7-lib/lib/libLLVM.so.23.1+0x134040f)
       >  #9 0x00007fffee102f60 llvm::MachineFunctionPass::runOnFunction(llvm::Function&) (/nix/store/d120s4vdan0x8y09218j8axc5rf9nh8k-llvm-23.1.7-lib/lib/libLLVM.so.23.1+0x1302f60)
       > #10 0x00007fffedcce8a3 llvm::FPPassManager::runOnFunction(llvm::Function&) (/nix/store/d120s4vdan0x8y09218j8axc5rf9nh8k-llvm-23.1.7-lib/lib/libLLVM.so.23.1+0xece8a3)
       > #11 0x00007fffedccf785 (anonymous namespace)::MPPassManager::runOnModule(llvm::Module&) (/nix/store/d120s4vdan0x8y09218j8axc5rf9nh8k-llvm-23.1.7-lib/lib/libLLVM.so.23.1+0xecf785)
       > #12 0x00007fffedcd0462 llvm::legacy::PassManagerImpl::run(llvm::Module&) (/nix/store/d120s4vdan0x8y09218j8axc5rf9nh8k-llvm-23.1.7-lib/lib/libLLVM.so.23.1+0xed0462)
       > #13 0x0000555555578290 compileModule(char**, llvm::SmallVectorImpl<llvm::PassPlugin>&, llvm::LLVMContext&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char>>&) (/nix/store/wpysjbj5anwnwfilxjv40zzyyf2820q2-llvm-23.1.7/bin/llc+0x24290)
       > #14 0x00005555555697df main (/nix/store/wpysjbj5anwnwfilxjv40zzyyf2820q2-llvm-23.1.7/bin/llc+0x157df)
       > #15 0x00007fffec62b391 __libc_start_call_main (/nix/store/q4ncxd1d509cmav0w39vfsavxq85ljrl-glibc-2.44-94/lib/libc.so.6+0x2b391)
       > #16 0x00007fffec62b4a8 __libc_start_main@GLIBC_2.2.5 (/nix/store/q4ncxd1d509cmav0w39vfsavxq85ljrl-glibc-2.44-94/lib/libc.so.6+0x2b4a8)
       > #17 0x000055555556aee5 _start (/nix/store/wpysjbj5anwnwfilxjv40zzyyf2820q2-llvm-23.1.7/bin/llc+0x16ee5)
       > make: *** [Makefile:101: opensnitch-dns.o] Aborted (core dumped)
       > rm opensnitch-dns.bc
       For full logs, run:
         nix log /nix/store/qy6c933p4mcqbyhrhlpzszwyrcs4i76q-opensnitch_ebpf-1.8.0-6.18.71.drv
error: Cannot build '/nix/store/nr44hhy1dn2kni12pwf36dlslyfx6qnx-config.json.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4327nq5q3wjxqvnrpjb647i2m71arz8s-config.json
error: Cannot build '/nix/store/m6sf4ac20wxzv5njijkkk3c11hh88xd7-opensnitch-config.json.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/25q0ffrga5dyd9akhaayc8f3cp7a8x26-opensnitch-config.json
error: Cannot build '/nix/store/gy14mm76vyva1qsdfkkxg62sp8mh7plb-unit-opensnitchd.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/17a4jf1lcksmiqpcyyqhj19ks40l3118-unit-opensnitchd.service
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
