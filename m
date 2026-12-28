From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitcomet: 0.2.3 -> 0.4.0
Date: Mon, 28 Dec 2026 18:38:21 +0000
Message-ID: <607308.c8160450102@nixpkgs.nixlore.dev>
In-Reply-To: <607308@nixpkgs.nixlore.dev>
References: <607308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607308#issuecomment-8160450102
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It ICE'd on my machine. Perhaps by chance? 

```

warning: `mermaid-rs-renderer` (lib test) generated 3 warnings
error: rustc interrupted by SIGSEGV, printing backtrace

/nix/store/pi8dg82nb6mcmya8z63wm8icvga65pws-rustc-1.100.1/bin/../lib/librustc_driver-407cfc1b181f3207.so(+0x8bbf54) [0x7ffff2cbbf54]
/nix/store/q86pn87dyqi4zmssw86hwsmjfriyvxz7-glibc-2.44-109/lib/libc.so.6(+0x42a30) [0x7ffff2042a30]
/nix/store/jb8pr4p1v4y8p7ix7z3x342h4y1kdv1c-llvm-23.1.7-lib/lib/libLLVM.so.23.1(_ZN4llvm10BasicBlock4phisEv+0x4) [0x7fffe7d62f94]
/nix/store/jb8pr4p1v4y8p7ix7z3x342h4y1kdv1c-llvm-23.1.7-lib/lib/libLLVM.so.23.1(_ZN4llvm8peelLoopEPNS_4LoopEjbPNS_8LoopInfoEPNS_15ScalarEvolutionERNS_13DominatorTreeEPNS_15AssumptionCacheEbRNS_8ValueMapIPKNS_5ValueENS_14WeakTrackingVHENS_14ValueMapConfigISD_NS_3sys10SmartMutexILb0EEEEEEE+0x6a2) [0x7fffe90b3f02]
/nix/store/jb8pr4p1v4y8p7ix7z3x342h4y1kdv1c-llvm-23.1.7-lib/lib/libLLVM.so.23.1(+0x26ffdb3) [0x7fffe96ffdb3]
/nix/store/jb8pr4p1v4y8p7ix7z3x342h4y1kdv1c-llvm-23.1.7-lib/lib/libLLVM.so.23.1(_ZN4llvm18LoopFullUnrollPass3runERNS_4LoopERNS_15AnalysisManagerIS1_JRNS_27LoopStandardAnalysisResultsEEEES5_RNS_10LPMUpdaterE+0x1c9) [0x7fffe97013a9]
/nix/store/jb8pr4p1v4y8p7ix7z3x342h4y1kdv1c-llvm-23.1.7-lib/lib/libLLVM.so.23.1(+0x63115a2) [0x7fffed3115a2]
/nix/store/jb8pr4p1v4y8p7ix7z3x342h4y1kdv1c-llvm-23.1.7-lib/lib/libLLVM.so.23.1(+0x26b7394) [0x7fffe96b7394]
/nix/store/jb8pr4p1v4y8p7ix7z3x342h4y1kdv1c-llvm-23.1.7-lib/lib/libLLVM.so.23.1(_ZN4llvm11PassManagerINS_4LoopENS_15AnalysisManagerIS1_JRNS_27LoopStandardAnalysisResultsEEEEJS4_RNS_10LPMUpdaterEEE24runWithoutLoopNestPassesERS1_RS5_S4_S7_+0x117) [0x7fffe96b67b7]
/nix/store/jb8pr4p1v4y8p7ix7z3x342h4y1kdv1c-llvm-23.1.7-lib/lib/libLLVM.so.23.1(_ZN4llvm11PassManagerINS_4LoopENS_15AnalysisManagerIS1_JRNS_27LoopStandardAnalysisResultsEEEEJS4_RNS_10LPMUpdaterEEE3runERS1_RS5_S4_S7_+0x2b) [0x7fffe96b6e4b]
/nix/store/jb8pr4p1v4y8p7ix7z3x342h4y1kdv1c-llvm-23.1.7-lib/lib/libLLVM.so.23.1(_ZN4llvm25FunctionToLoopPassAdaptor3runERNS_8FunctionERNS_15AnalysisManagerIS1_JEEE+0x827) [0x7fffe96b93c7]
/nix/store/jb8pr4p1v4y8p7ix7z3x342h4y1kdv1c-llvm-23.1.7-lib/lib/libLLVM.so.23.1(+0x463e7f2) [0x7fffeb63e7f2]
/nix/store/jb8pr4p1v4y8p7ix7z3x342h4y1kdv1c-llvm-23.1.7-lib/lib/libLLVM.so.23.1(_ZN4llvm11PassManagerINS_8FunctionENS_15AnalysisManagerIS1_JEEEJEE3runERS1_RS3_+0x419) [0x7fffe7f2f159]
/nix/store/jb8pr4p1v4y8p7ix7z3x342h4y1kdv1c-llvm-23.1.7-lib/lib/libLLVM.so.23.1(+0x46409a2) [0x7fffeb6409a2]
/nix/store/jb8pr4p1v4y8p7ix7z3x342h4y1kdv1c-llvm-23.1.7-lib/lib/libLLVM.so.23.1(_ZN4llvm27ModuleToFunctionPassAdaptor3runERNS_6ModuleERNS_15AnalysisManagerIS1_JEEE+0x4ba) [0x7fffe7f2da3a]
/nix/store/jb8pr4p1v4y8p7ix7z3x342h4y1kdv1c-llvm-23.1.7-lib/lib/libLLVM.so.23.1(+0x4641092) [0x7fffeb641092]
/nix/store/jb8pr4p1v4y8p7ix7z3x342h4y1kdv1c-llvm-23.1.7-lib/lib/libLLVM.so.23.1(_ZN4llvm11PassManagerINS_6ModuleENS_15AnalysisManagerIS1_JEEEJEE3runERS1_RS3_+0x419) [0x7fffe7f2ce99]
/nix/store/pi8dg82nb6mcmya8z63wm8icvga65pws-rustc-1.100.1/bin/../lib/librustc_driver-407cfc1b181f3207.so(+0xde1cc7) [0x7ffff31e1cc7]
/nix/store/pi8dg82nb6mcmya8z63wm8icvga65pws-rustc-1.100.1/bin/../lib/librustc_driver-407cfc1b181f3207.so(+0xd31921) [0x7ffff3131921]
/nix/store/pi8dg82nb6mcmya8z63wm8icvga65pws-rustc-1.100.1/bin/../lib/librustc_driver-407cfc1b181f3207.so(+0xcc2caf) [0x7ffff30c2caf]
/nix/store/pi8dg82nb6mcmya8z63wm8icvga65pws-rustc-1.100.1/bin/../lib/librustc_driver-407cfc1b181f3207.so(_RNvXs1_NtNtCslr2c0VC65X1_18rustc_codegen_llvm4back12llvm_backendNtB5_18LlvmCodegenBackendNtNtNtCshbWBBrIZ54g_17rustc_codegen_ssa6traits5write19WriteBackendMethods28optimize_and_codegen_fat_lto+0xe5) [0x7ffff313d885]
/nix/store/pi8dg82nb6mcmya8z63wm8icvga65pws-rustc-1.100.1/bin/../lib/librustc_driver-407cfc1b181f3207.so(+0xcaa321) [0x7ffff30aa321]
/nix/store/pi8dg82nb6mcmya8z63wm8icvga65pws-rustc-1.100.1/bin/../lib/librustc_driver-407cfc1b181f3207.so(+0xce3e8f) [0x7ffff30e3e8f]
/nix/store/pi8dg82nb6mcmya8z63wm8icvga65pws-rustc-1.100.1/bin/../lib/librustc_driver-407cfc1b181f3207.so(+0xcbb534) [0x7ffff30bb534]
/nix/store/pi8dg82nb6mcmya8z63wm8icvga65pws-rustc-1.100.1/bin/../lib/librustc_driver-407cfc1b181f3207.so(_RNvXs3_NtNtCslr2c0VC65X1_18rustc_codegen_llvm4back12llvm_backendNtB5_18LlvmCodegenBackendNtNtNtCshbWBBrIZ54g_17rustc_codegen_ssa6traits7backend14CodegenBackend12join_codegen+0xb5) [0x7ffff313f7e5]
/nix/store/pi8dg82nb6mcmya8z63wm8icvga65pws-rustc-1.100.1/bin/../lib/librustc_driver-407cfc1b181f3207.so(+0xbd31b0) [0x7ffff2fd31b0]
/nix/store/pi8dg82nb6mcmya8z63wm8icvga65pws-rustc-1.100.1/bin/../lib/librustc_driver-407cfc1b181f3207.so(_RNvMNtCs4JKVTcV21KP_15rustc_interface7queriesNtB2_6Linker4link+0x8a) [0x7ffff2fa139a]
/nix/store/pi8dg82nb6mcmya8z63wm8icvga65pws-rustc-1.100.1/bin/../lib/librustc_driver-407cfc1b181f3207.so(+0x97728f) [0x7ffff2d7728f]
/nix/store/pi8dg82nb6mcmya8z63wm8icvga65pws-rustc-1.100.1/bin/../lib/librustc_driver-407cfc1b181f3207.so(+0x96221c) [0x7ffff2d6221c]
/nix/store/pi8dg82nb6mcmya8z63wm8icvga65pws-rustc-1.100.1/bin/../lib/librustc_driver-407cfc1b181f3207.so(+0x8b3b2f) [0x7ffff2cb3b2f]
/nix/store/pi8dg82nb6mcmya8z63wm8icvga65pws-rustc-1.100.1/bin/../lib/librustc_driver-407cfc1b181f3207.so(+0x8b87cb) [0x7ffff2cb87cb]
/nix/store/pi8dg82nb6mcmya8z63wm8icvga65pws-rustc-1.100.1/bin/../lib/librustc_driver-407cfc1b181f3207.so(+0x474d2c7) [0x7ffff6b4d2c7]
/nix/store/q86pn87dyqi4zmssw86hwsmjfriyvxz7-glibc-2.44-109/lib/libc.so.6(+0x9f751) [0x7ffff209f751]
/nix/store/q86pn87dyqi4zmssw86hwsmjfriyvxz7-glibc-2.44-109/lib/libc.so.6(+0x12bd8c) [0x7ffff212bd8c]

note: we would appreciate a report at https://github.com/rust-lang/rust
note: backtrace dumped due to SIGSEGV! resuming signal

thread 'main' (15673) panicked at cargo-auditable/src/rustc_wrapper.rs:34:10:
rustc was terminated by a deadly signal
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `gitcomet-ui-kit` (lib test)
```
