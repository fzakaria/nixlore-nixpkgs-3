From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix androidndk "ensure unaffected test"
Date: Wed, 01 Aug 2018 21:15:48 +0000
Message-ID: <44308.c409726083@nixpkgs.nixlore.dev>
In-Reply-To: <44308@nixpkgs.nixlore.dev>
References: <44308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44308#issuecomment-409726083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44308&attempt_id=c51c541c-1e2a-4e5d-b20d-52577bd4f551)

Attempted: libapparmor, libgcrypt, libtasn1, llvm, lzip

Partial log (click to expand)
```
/build/llvm/lib/CodeGen/WinEHPrepare.cpp:1017:6: warning: 'void {anonymous}::WinEHPrepare::verifyPreparedFunclets(llvm::Function&)' defined but not used [-Wunused-function]
 void WinEHPrepare::verifyPreparedFunclets(Function &F) {
      ^~~~~~~~~~~~
[ 17%] Building CXX object lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/XRayInstrumentation.cpp.o
[ 17%] Linking CXX static library ../libLLVMCodeGen.a
[ 17%] Built target LLVMCodeGen
Scanning dependencies of target LLVMSelectionDAG
[ 17%] Building CXX object lib/CodeGen/SelectionDAG/CMakeFiles/LLVMSelectionDAG.dir/DAGCombiner.cpp.o
building of '/nix/store/8z8zqhifpbfqq8iqni5l9m66fqs6ram1-llvm-5.0.2.drv' timed out after 3600 seconds
error: build of '/nix/store/8z8zqhifpbfqq8iqni5l9m66fqs6ram1-llvm-5.0.2.drv' failed
```
