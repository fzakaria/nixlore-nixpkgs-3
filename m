From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvm-7.0.1 build fails: undefined reference to `__divmoddi4'
Date: Wed, 27 Feb 2019 11:17:41 +0000
Message-ID: <56457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56457
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
[ 79%] Building CXX object lib/Target/WebAssembly/CMakeFiles/LLVMWebAssemblyCodeGen.dir/WebAssemblyRuntimeLibcallSignatures.cpp.o
[ 79%] Building CXX object lib/Target/WebAssembly/CMakeFiles/LLVMWebAssemblyCodeGen.dir/WebAssemblySelectionDAGInfo.cpp.o
[ 79%] Building CXX object lib/Target/X86/CMakeFiles/LLVMX86CodeGen.dir/X86SelectionDAGInfo.cpp.o
[ 79%] Building CXX object lib/Target/X86/CMakeFiles/LLVMX86CodeGen.dir/X86ShuffleDecodeConstantPool.cpp.o
[ 79%] Building CXX object lib/Target/X86/CMakeFiles/LLVMX86CodeGen.dir/X86SpeculativeLoadHardening.cpp.o
[ 79%] Building CXX object lib/Target/WebAssembly/CMakeFiles/LLVMWebAssemblyCodeGen.dir/WebAssemblySetP2AlignOperands.cpp.o
[ 79%] Building CXX object lib/Target/WebAssembly/CMakeFiles/LLVMWebAssemblyCodeGen.dir/WebAssemblyStoreResults.cpp.o
[ 79%] Building CXX object lib/Target/X86/CMakeFiles/LLVMX86CodeGen.dir/X86Subtarget.cpp.o
[ 79%] Building CXX object lib/Target/WebAssembly/CMakeFiles/LLVMWebAssemblyCodeGen.dir/WebAssemblyTargetObjectFile.cpp.o
[ 79%] Building CXX object lib/Target/X86/CMakeFiles/LLVMX86CodeGen.dir/X86TargetObjectFile.cpp.o
[ 79%] Building CXX object lib/Target/X86/CMakeFiles/LLVMX86CodeGen.dir/X86TargetTransformInfo.cpp.o
[ 79%] Building CXX object lib/Target/WebAssembly/CMakeFiles/LLVMWebAssemblyCodeGen.dir/WebAssemblyUtilities.cpp.o
[ 79%] Building CXX object lib/Target/WebAssembly/CMakeFiles/LLVMWebAssemblyCodeGen.dir/WebAssemblyTargetTransformInfo.cpp.o
[ 79%] Building CXX object lib/Target/X86/CMakeFiles/LLVMX86CodeGen.dir/X86VZeroUpper.cpp.o
[ 79%] Building CXX object lib/Target/WebAssembly/CMakeFiles/LLVMWebAssemblyCodeGen.dir/WebAssemblyTargetMachine.cpp.o
[ 79%] Building CXX object lib/Target/X86/CMakeFiles/LLVMX86CodeGen.dir/X86TargetMachine.cpp.o
[ 79%] Building CXX object lib/Target/WebAssembly/CMakeFiles/LLVMWebAssemblyCodeGen.dir/WebAssemblySubtarget.cpp.o
[ 79%] Building CXX object lib/Target/X86/CMakeFiles/LLVMX86CodeGen.dir/X86WinAllocaExpander.cpp.o
[ 79%] Building CXX object lib/Target/X86/CMakeFiles/LLVMX86CodeGen.dir/X86WinEHState.cpp.o
[ 79%] Linking CXX static library ../../libLLVMWebAssemblyCodeGen.a
[ 79%] Built target LLVMWebAssemblyCodeGen
[ 79%] Linking CXX static library ../../libLLVMX86CodeGen.a
[ 79%] Built target LLVMX86CodeGen
Scanning dependencies of target LLVM
[ 79%] Building CXX object tools/llvm-shlib/CMakeFiles/LLVM.dir/libllvm.cpp.o
[ 79%] Linking CXX shared library ../../lib/libLLVM-7.so
Scanning dependencies of target LLVMExegesisX86
[ 79%] Building CXX object tools/llvm-exegesis/lib/X86/CMakeFiles/LLVMExegesisX86.dir/Target.cpp.o
/nix/store/kxyqxj2k4c2iwrb5lk9wx1jz01chmsiq-binutils-2.31.1/bin/ld: ../../lib/libLLVMAnalysis.a(LoopAccessAnalysis.cpp.o): in function `llvm::getPtrStride(llvm::PredicatedScalarEvolution&, llvm::Value*, llvm::Loop const*, llvm::DenseMap<llvm::Value const*, llvm::Value*, llvm::DenseMapInfo<llvm::Value const*>, llvm::detail::DenseMapPair<llvm::Value const*, llvm::Value*> > const&, bool, bool)':
LoopAccessAnalysis.cpp:(.text._ZN4llvm12getPtrStrideERNS_25PredicatedScalarEvolutionEPNS_5ValueEPKNS_4LoopERKNS_8DenseMapIPKS2_S3_NS_12DenseMapInfoIS9_EENS_6detail12DenseMapPairIS9_S3_EEEEbb+0x147): undefined reference to `__divmoddi4'
/nix/store/kxyqxj2k4c2iwrb5lk9wx1jz01chmsiq-binutils-2.31.1/bin/ld: ../../lib/libLLVMAArch64CodeGen.a(AArch64InstrInfo.cpp.o): in function `scaleOffset(unsigned int, long long&)':
AArch64InstrInfo.cpp:(.text.unlikely._ZL11scaleOffsetjRx+0x80): undefined reference to `__divmoddi4'
/nix/store/kxyqxj2k4c2iwrb5lk9wx1jz01chmsiq-binutils-2.31.1/bin/ld: ../../lib/libLLVMInstCombine.a(InstructionCombining.cpp.o): in function `.L494':
InstructionCombining.cpp:(.text._ZN4llvm12InstCombiner19FindElementAtOffsetEPNS_11PointerTypeExRNS_15SmallVectorImplIPNS_5ValueEEE+0x6b1): undefined reference to `__divmoddi4'
/nix/store/kxyqxj2k4c2iwrb5lk9wx1jz01chmsiq-binutils-2.31.1/bin/ld: ../../lib/libLLVMScalarOpts.a(SeparateConstOffsetFromGEP.cpp.o): in function `.L1609':
SeparateConstOffsetFromGEP.cpp:(.text._ZN12_GLOBAL__N_126SeparateConstOffsetFromGEP13runOnFunctionERN4llvm8FunctionE+0x1399): undefined reference to `__divmoddi4'
/nix/store/kxyqxj2k4c2iwrb5lk9wx1jz01chmsiq-binutils-2.31.1/bin/ld: ../../lib/libLLVMVectorize.a(LoopVectorize.cpp.o): in function `llvm::LoopVectorizePass::processLoop(llvm::Loop*)':
LoopVectorize.cpp:(.text._ZN4llvm17LoopVectorizePass11processLoopEPNS_4LoopE+0x2755): undefined reference to `__divmoddi4'
/nix/store/kxyqxj2k4c2iwrb5lk9wx1jz01chmsiq-binutils-2.31.1/bin/ld: ../../lib/libLLVMTransformUtils.a(LoopUtils.cpp.o):LoopUtils.cpp:(.text._ZN4llvm19InductionDescriptor14isInductionPHIEPNS_7PHINodeEPKNS_4LoopEPNS_15ScalarEvolutionERS0_PKNS_4SCEVEPNS_15SmallVectorImplIPNS_11InstructionEEE+0x4bc): more undefined references to `__divmoddi4' follow
collect2: error: ld returned 1 exit status
make[2]: *** [tools/llvm-shlib/CMakeFiles/LLVM.dir/build.make:277: lib/libLLVM-7.so] Error 1
make[1]: *** [CMakeFiles/Makefile2:26359: tools/llvm-shlib/CMakeFiles/LLVM.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 79%] Linking CXX static library ../../../../lib/libLLVMExegesisX86.a
[ 79%] Built target LLVMExegesisX86
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/nymydcck50p4dp0brixa53136i73f26q-llvm-7.0.1.drv' failed with exit code 2
cannot build derivation '/nix/store/rg766yxmbcx37g9kijpmswlpqh8xw22h-rustc-1.32.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/in6qkc3jrb8ndmzrdw8km2qjf8i1phi9-cargo-1.32.0.drv': 1 dependencies couldn't be built
```
### Steps to reproduce

Use nixpkgs master https://github.com/NixOS/nixpkgs/commit/3a4d497a6fb18c0c86586a2022bf7afc3df3a704 or later, rebuild a system that depends on rustc/cargo.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.25-hardened, NixOS, 19.03.git.cb300d8 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-18.09.1922.97e0d53d669"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

cc @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56457
