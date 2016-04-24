From: "bsmt" <bsmt@krax.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] add shared library changes from another version
Date: Sun, 24 Apr 2016 22:52:51 +0000
Message-ID: <14962.patch.4f6f14d35496@nixpkgs.nixlore.dev>
In-Reply-To: <14962@nixpkgs.nixlore.dev>
References: <14962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14962/commits/4f6f14d35496efc7fc9849fe8e427d377a6f6923
X-GitHub-Login: bsmt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/3.8/llvm.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/3.8/llvm.nix b/pkgs/development/compilers/llvm/3.8/llvm.nix
index 37f6cb48c519..9a1502859da6 100644
--- a/pkgs/development/compilers/llvm/3.8/llvm.nix
+++ b/pkgs/development/compilers/llvm/3.8/llvm.nix
@@ -48,12 +48,13 @@ in stdenv.mkDerivation rec
     "-DLLVM_ENABLE_FFI=ON"
     "-DLLVM_ENABLE_RTTI=ON"
   ] ++ stdenv.lib.optional enableSharedLibraries
-    "-DBUILD_SHARED_LIBS=ON"
+      "-DBUILD_SHARED_LIBS=OFF" # make libLLVM.so have no dynamic dependencies
+      "-DLLVM_BUILD_LLVM_DYLIB_ON"
+      "-DLLVM_DYLIB_EXPORT_ALL=ON"
     ++ stdenv.lib.optional (!isDarwin)
     "-DLLVM_BINUTILS_INCDIR=${binutils}/include"
     ++ stdenv.lib.optionals (isDarwin)
   [
-    #"-DLLVM_ENABLE_LIBCXX=ON"
     "-DCMAKE_CXX_FLAGS=-stdlib=libc++"
     "-DCAN_TARGET_i386=false"
   ];
