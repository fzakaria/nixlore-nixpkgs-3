From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang is slow on NixOS
Date: Wed, 05 Oct 2016 13:44:33 +0000
Message-ID: <19195.c251678577@nixpkgs.nixlore.dev>
In-Reply-To: <19195@nixpkgs.nixlore.dev>
References: <19195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19195#issuecomment-251678577
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wow, 0.5s is a really long time.  Are you seeing the same time when just doing 'clang -v' (not compiling anything)?

On my NixOS machine I'm seeing 0.25s on clang_37 and 0.02s with clang_38 using:

`nix-shell -p clang_37 --run "time clang -v"`
and
`nix-shell -p clang_38 --run "time clang -v"`

AFAIK 3.8 onwards we build a single shared library but things don't link against it by default, they link against the static libraries:

`nix-shell --pure -p clang_37.cc -p binutils -p which --run 'readelf -d $(which clang)'`
produces:

```
Dynamic section at offset 0x13cd040 contains 122 entries:
  Tag        Type                         Name/Value
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMAArch64CodeGen.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMAArch64AsmPrinter.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMAArch64AsmParser.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMAArch64Desc.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMAArch64Info.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMAArch64Disassembler.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMAMDGPUCodeGen.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMAMDGPUAsmPrinter.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMAMDGPUAsmParser.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMAMDGPUDesc.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMAMDGPUInfo.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMARMCodeGen.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMARMAsmPrinter.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMARMAsmParser.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMARMDesc.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMARMInfo.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMARMDisassembler.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMBPFCodeGen.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMBPFAsmPrinter.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMBPFDesc.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMBPFInfo.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMCppBackendCodeGen.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMCppBackendInfo.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMHexagonCodeGen.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMHexagonDesc.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMHexagonInfo.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMHexagonDisassembler.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMMipsCodeGen.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMMipsAsmPrinter.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMMipsAsmParser.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMMipsDesc.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMMipsInfo.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMMipsDisassembler.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMMSP430CodeGen.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMMSP430AsmPrinter.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMMSP430Desc.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMMSP430Info.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMNVPTXCodeGen.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMNVPTXAsmPrinter.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMNVPTXDesc.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMNVPTXInfo.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMPowerPCCodeGen.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMPowerPCAsmPrinter.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMPowerPCAsmParser.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMPowerPCDesc.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMPowerPCInfo.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMPowerPCDisassembler.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMSparcCodeGen.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMSparcAsmPrinter.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMSparcAsmParser.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMSparcDesc.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMSparcInfo.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMSparcDisassembler.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMSystemZCodeGen.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMSystemZAsmPrinter.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMSystemZAsmParser.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMSystemZDesc.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMSystemZInfo.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMSystemZDisassembler.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMX86CodeGen.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMX86AsmPrinter.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMX86AsmParser.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMX86Desc.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMX86Info.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMX86Disassembler.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMXCoreCodeGen.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMXCoreAsmPrinter.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMXCoreDesc.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMXCoreInfo.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMXCoreDisassembler.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMCodeGen.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMipa.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMVectorize.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMAnalysis.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMipo.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMInstCombine.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMInstrumentation.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMObjCARCOpts.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMScalarOpts.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMTransformUtils.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMBitWriter.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMIRReader.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMLinker.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMObject.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMProfileData.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMTarget.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMOption.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMMCParser.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMBitReader.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMCore.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMMC.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libLLVMSupport.so.3.7]
 0x0000000000000001 (NEEDED)             Shared library: [libstdc++.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libm.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/pw9h85s9xcgkya8bj9yivhmn2gblphg8-llvm-3.7.1/lib:/nix/store/jm1n87rp8vr90j9ahcrfzr57nc2r8vgf-glibc-2.24/lib:/nix/store/djd2r4cnbcx4vfbj1qalg85vjbcslwxv-gcc-5.4.0-lib/lib]
 0x000000000000000c (INIT)               0x5647f0
 0x000000000000000d (FINI)               0x148a46c
 0x0000000000000019 (INIT_ARRAY)         0x193cdd8
 0x000000000000001b (INIT_ARRAYSZ)       24 (bytes)
 0x000000000000001a (FINI_ARRAY)         0x193cdf0
 0x000000000000001c (FINI_ARRAYSZ)       8 (bytes)
 0x0000000000000004 (HASH)               0x4002e0
 0x0000000000000005 (STRTAB)             0x45e7f0
 0x0000000000000006 (SYMTAB)             0x411138
 0x000000000000000a (STRSZ)              1004156 (bytes)
 0x000000000000000b (SYMENT)             24 (bytes)
 0x0000000000000015 (DEBUG)              0x0
 0x0000000000000003 (PLTGOT)             0x19cd830
 0x0000000000000002 (PLTRELSZ)           48 (bytes)
 0x0000000000000014 (PLTREL)             RELA
 0x0000000000000017 (JMPREL)             0x5647c0
 0x0000000000000007 (RELA)               0x55a2a8
 0x0000000000000008 (RELASZ)             42264 (bytes)
 0x0000000000000009 (RELAENT)            24 (bytes)
 0x000000000000001e (FLAGS)              BIND_NOW
 0x000000006ffffffb (FLAGS_1)            Flags: NOW
 0x000000006ffffffe (VERNEED)            0x55a1a8
 0x000000006fffffff (VERNEEDNUM)         3
 0x000000006ffffff0 (VERSYM)             0x553a6c
 0x0000000000000000 (NULL)               0x0
```

vs

`nix-shell --pure -p clang_38.cc -p binutils -p which --run 'readelf -d $(which clang)'`

```
Dynamic section at offset 0x36d5230 contains 33 entries:
  Tag        Type                         Name/Value
 0x0000000000000001 (NEEDED)             Shared library: [librt.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libdl.so.2]
 0x0000000000000001 (NEEDED)             Shared library: [libncursesw.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libpthread.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [libz.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libstdc++.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libm.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [ld-linux-x86-64.so.2]
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/4qc6mqycx15syj9zqgk7ibimrg4yh09x-ncurses-6.0/lib:/nix/store/wz7l2zqdsa78jxnzkigv5gy2c7hxnbxh-zlib-1.2.8/lib:/nix/store/jm1n87rp8vr90j9ahcrfzr57nc2r8vgf-glibc-2.24/lib:/nix/store/djd2r4cnbcx4vfbj1qalg85vjbcslwxv-gcc-5.4.0-lib/lib]
 0x000000000000000c (INIT)               0x75c5e8
 0x000000000000000d (FINI)               0x2c0040c
 0x0000000000000019 (INIT_ARRAY)         0x3984190
 0x000000000000001b (INIT_ARRAYSZ)       2080 (bytes)
 0x000000000000001a (FINI_ARRAY)         0x39849b0
 0x000000000000001c (FINI_ARRAYSZ)       8 (bytes)
 0x0000000000000004 (HASH)               0x400318
 0x0000000000000005 (STRTAB)             0x4eca10
 0x0000000000000006 (SYMTAB)             0x429ad0
 0x000000000000000a (STRSZ)              2419887 (bytes)
 0x000000000000000b (SYMENT)             24 (bytes)
 0x0000000000000015 (DEBUG)              0x0
 0x0000000000000003 (PLTGOT)             0x3cd5490
 0x0000000000000007 (RELA)               0x74bcb0
 0x0000000000000008 (RELASZ)             67896 (bytes)
 0x0000000000000009 (RELAENT)            24 (bytes)
 0x000000000000001e (FLAGS)              BIND_NOW
 0x000000006ffffffb (FLAGS_1)            Flags: NOW
 0x000000006ffffffe (VERNEED)            0x74bab0
 0x000000006fffffff (VERNEEDNUM)         8
 0x000000006ffffff0 (VERSYM)             0x73b6c0
 0x0000000000000000 (NULL)               0x0
```

Note that in clang_38 no LLVM bits are linked to dynamically.

(This is using latest 16.09)

Two possible solutions:
- Build 3.7 into static libraries
- Build with "-DLLVM_TARGETS_TO_BUILD=host" by default to avoid building support for all supported targets.

(Or both!)

I'd suggest the first option since as [mentioned in their documentation](http://llvm.org/releases/3.7.0/docs/CMake.html) building into shared libraries is not recommended-- the issue at hand may be part of the reason why.
