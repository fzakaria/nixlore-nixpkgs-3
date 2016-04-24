From: "bsmt" <bsmt@krax.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] More dumb errors...
Date: Sun, 24 Apr 2016 22:52:52 +0000
Message-ID: <14962.patch.0e338099616d@nixpkgs.nixlore.dev>
In-Reply-To: <14962@nixpkgs.nixlore.dev>
References: <14962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14962/commits/0e338099616dccbc6bc5caf9732a3593af906162
X-GitHub-Login: bsmt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/3.8/llvm.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/3.8/llvm.nix b/pkgs/development/compilers/llvm/3.8/llvm.nix
index 9a1502859da6..67f69a357b46 100644
--- a/pkgs/development/compilers/llvm/3.8/llvm.nix
+++ b/pkgs/development/compilers/llvm/3.8/llvm.nix
@@ -48,9 +48,11 @@ in stdenv.mkDerivation rec
     "-DLLVM_ENABLE_FFI=ON"
     "-DLLVM_ENABLE_RTTI=ON"
   ] ++ stdenv.lib.optional enableSharedLibraries
+  [
       "-DBUILD_SHARED_LIBS=OFF" # make libLLVM.so have no dynamic dependencies
       "-DLLVM_BUILD_LLVM_DYLIB_ON"
       "-DLLVM_DYLIB_EXPORT_ALL=ON"
+  ]
     ++ stdenv.lib.optional (!isDarwin)
     "-DLLVM_BINUTILS_INCDIR=${binutils}/include"
     ++ stdenv.lib.optionals (isDarwin)
@@ -62,7 +64,7 @@ in stdenv.mkDerivation rec
   # NIX_LDFLAGS = "-lpthread";
 
   postBuild = ''
-    rm -rf $out
+    rm -rf $outs
     paxmark m bin/{lli, llvm-rtdyld}
 
     paxmark m unittests/ExecutionEngine/JIT/JITTests
