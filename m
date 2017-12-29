From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple lib output directories for llvm package
Date: Fri, 29 Dec 2017 22:54:37 +0000
Message-ID: <33127.c354509878@nixpkgs.nixlore.dev>
In-Reply-To: <33127@nixpkgs.nixlore.dev>
References: <33127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33127#issuecomment-354509878
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But if I install llvm with nix-env -i llvm I get the following two new store paths. I don't see anything missing. It's just that static and dynamic libs are separated.

`ls /nix/store/lczjzqx9274si9f108lwjzk9c1y6j26r-llvm-5.0.0-lib/lib/
libLLVM-5.0.0.so  libLLVM-5.0.so  libLLVM.so

ls /nix/store/pgh8m27njka2a7wrgad3yixvq8mky0g6-llvm-5.0.0/lib/
BugpointPasses.so             libLLVMMCParser.a
clang                         libLLVMMipsAsmParser.a
cmake                         libLLVMMipsAsmPrinter.a
libLLVMAArch64AsmParser.a     libLLVMMipsCodeGen.a
libLLVMAArch64AsmPrinter.a    libLLVMMipsDesc.a
libLLVMAArch64CodeGen.a       libLLVMMipsDisassembler.a
libLLVMAArch64Desc.a          libLLVMMipsInfo.a
libLLVMAArch64Disassembler.a  libLLVMMIRParser.a
libLLVMAArch64Info.a          libLLVMMSP430AsmPrinter.a
libLLVMAArch64Utils.a         libLLVMMSP430CodeGen.a
libLLVMAMDGPUAsmParser.a      libLLVMMSP430Desc.a
libLLVMAMDGPUAsmPrinter.a     libLLVMMSP430Info.a
libLLVMAMDGPUCodeGen.a        libLLVMNVPTXAsmPrinter.a
libLLVMAMDGPUDesc.a           libLLVMNVPTXCodeGen.a
libLLVMAMDGPUDisassembler.a   libLLVMNVPTXDesc.a
libLLVMAMDGPUInfo.a           libLLVMNVPTXInfo.a
libLLVMAMDGPUUtils.a          libLLVMObjCARCOpts.a
libLLVMAnalysis.a             libLLVMObject.a
libLLVMARMAsmParser.a         libLLVMObjectYAML.a
libLLVMARMAsmPrinter.a        libLLVMOption.a
libLLVMARMCodeGen.a           libLLVMOrcJIT.a
libLLVMARMDesc.a              libLLVMPasses.a
libLLVMARMDisassembler.a      libLLVMPowerPCAsmParser.a
libLLVMARMInfo.a              libLLVMPowerPCAsmPrinter.a
libLLVMAsmParser.a            libLLVMPowerPCCodeGen.a
libLLVMAsmPrinter.a           libLLVMPowerPCDesc.a
libLLVMBinaryFormat.a         libLLVMPowerPCDisassembler.a
libLLVMBitReader.a            libLLVMPowerPCInfo.a
libLLVMBitWriter.a            libLLVMProfileData.a
libLLVMBPFAsmPrinter.a        libLLVMRuntimeDyld.a
libLLVMBPFCodeGen.a           libLLVMScalarOpts.a
libLLVMBPFDesc.a              libLLVMSelectionDAG.a
libLLVMBPFDisassembler.a      libLLVMSparcAsmParser.a
libLLVMBPFInfo.a              libLLVMSparcAsmPrinter.a
libLLVMCodeGen.a              libLLVMSparcCodeGen.a
libLLVMCore.a                 libLLVMSparcDesc.a
libLLVMCoroutines.a           libLLVMSparcDisassembler.a
libLLVMCoverage.a             libLLVMSparcInfo.a
libLLVMDebugInfoCodeView.a    libLLVMSupport.a
libLLVMDebugInfoDWARF.a       libLLVMSymbolize.a
libLLVMDebugInfoMSF.a         libLLVMSystemZAsmParser.a
libLLVMDebugInfoPDB.a         libLLVMSystemZAsmPrinter.a
libLLVMDemangle.a             libLLVMSystemZCodeGen.a
libLLVMDlltoolDriver.a        libLLVMSystemZDesc.a
libLLVMExecutionEngine.a      libLLVMSystemZDisassembler.a
libLLVMGlobalISel.a           libLLVMSystemZInfo.a
libLLVMHexagonAsmParser.a     libLLVMTableGen.a
libLLVMHexagonCodeGen.a       libLLVMTarget.a
libLLVMHexagonDesc.a          libLLVMTransformUtils.a
libLLVMHexagonDisassembler.a  libLLVMVectorize.a
libLLVMHexagonInfo.a          libLLVMX86AsmParser.a
libLLVMInstCombine.a          libLLVMX86AsmPrinter.a
libLLVMInstrumentation.a      libLLVMX86CodeGen.a
libLLVMInterpreter.a          libLLVMX86Desc.a
libLLVMipo.a                  libLLVMX86Disassembler.a
libLLVMIRReader.a             libLLVMX86Info.a
libLLVMLanaiAsmParser.a       libLLVMX86Utils.a
libLLVMLanaiAsmPrinter.a      libLLVMXCoreAsmPrinter.a
libLLVMLanaiCodeGen.a         libLLVMXCoreCodeGen.a
libLLVMLanaiDesc.a            libLLVMXCoreDesc.a
libLLVMLanaiDisassembler.a    libLLVMXCoreDisassembler.a
libLLVMLanaiInfo.a            libLLVMXCoreInfo.a
libLLVMLibDriver.a            libLLVMXRay.a
libLLVMLineEditor.a           libLTO.so
libLLVMLinker.a               libLTO.so.5
libLLVMLTO.a                  libLTO.so.5.0.0
libLLVMMC.a                   LLVMgold.so
libLLVMMCDisassembler.a       LLVMHello.so
libLLVMMCJIT.a`
