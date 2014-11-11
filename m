From: "Eduard Bachmakov" <e.bachmakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/57] llvm-3.5: enable RTTI to support mesa
Date: Tue, 11 Nov 2014 12:59:53 +0000
Message-ID: <4943.patch.c0def4a16975@nixpkgs.nixlore.dev>
In-Reply-To: <4943@nixpkgs.nixlore.dev>
References: <4943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4943/commits/c0def4a169755c17db2203bae3c8d46f08cb6d99
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extracted from #6367.
---
 pkgs/development/compilers/llvm/3.5/llvm.nix | 1 +
 pkgs/top-level/all-packages.nix              | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/3.5/llvm.nix b/pkgs/development/compilers/llvm/3.5/llvm.nix
index bacd0b26643e..7e11caa66f0f 100644
--- a/pkgs/development/compilers/llvm/3.5/llvm.nix
+++ b/pkgs/development/compilers/llvm/3.5/llvm.nix
@@ -41,6 +41,7 @@ in stdenv.mkDerivation rec {
     "-DCMAKE_BUILD_TYPE=Release"
     "-DLLVM_BUILD_TESTS=ON"
     "-DLLVM_ENABLE_FFI=ON"
+    "-DLLVM_REQUIRES_RTTI=1"
   ] ++ stdenv.lib.optionals (!isDarwin) [
     "-DBUILD_SHARED_LIBS=ON"
     "-DLLVM_BINUTILS_INCDIR=${binutils}/include"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8faa7a548a95..25b34d791608 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3714,6 +3714,7 @@ let
 
   llvm = llvmPackages.llvm;
 
+  llvm_35 = llvmPackages_35.llvm;
   llvm_34 = llvmPackages_34.llvm;
   llvm_33 = llvm_v ../development/compilers/llvm/3.3/llvm.nix;
 
