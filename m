From: "Sebastien Bourdeauducq" <sb@m-labs.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm: support overriding experimental targets
Date: Thu, 31 Jan 2019 15:06:31 +0000
Message-ID: <54995.patch.3372f43b9443@nixpkgs.nixlore.dev>
In-Reply-To: <54995@nixpkgs.nixlore.dev>
References: <54995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54995/commits/3372f43b944330ffaa17b6f6f43f9698fc2d435a
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/6/llvm.nix | 3 ++-
 pkgs/development/compilers/llvm/7/llvm.nix | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/6/llvm.nix b/pkgs/development/compilers/llvm/6/llvm.nix
index 54617a075734..4754411110dd 100644
--- a/pkgs/development/compilers/llvm/6/llvm.nix
+++ b/pkgs/development/compilers/llvm/6/llvm.nix
@@ -15,6 +15,7 @@
 , enableManpages ? false
 # Mesa requires AMDGPU target
 , enableTargets ? [ stdenv.hostPlatform stdenv.targetPlatform "AMDGPU" ]
+, enableExperimentalTargets ? [ "WebAssembly" ]
 , enableSharedLibraries ? true
 }:
 
@@ -94,7 +95,7 @@ in stdenv.mkDerivation (rec {
     "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.targetPlatform.config}"
     "-DLLVM_TARGETS_TO_BUILD=${llvmBackendList enableTargets}"
-    "-DLLVM_EXPERIMENTAL_TARGETS_TO_BUILD=WebAssembly"
+    "-DLLVM_EXPERIMENTAL_TARGETS_TO_BUILD=${llvmBackendList enableExperimentalTargets}"
     "-DLLVM_ENABLE_DUMP=ON"
   ] ++ optionals enableSharedLibraries [
     "-DLLVM_LINK_LLVM_DYLIB=ON"
diff --git a/pkgs/development/compilers/llvm/7/llvm.nix b/pkgs/development/compilers/llvm/7/llvm.nix
index bff89812cae8..45c62c706984 100644
--- a/pkgs/development/compilers/llvm/7/llvm.nix
+++ b/pkgs/development/compilers/llvm/7/llvm.nix
@@ -16,6 +16,7 @@
 , enableSharedLibraries ? true
 # Mesa requires AMDGPU target
 , enableTargets ? [ stdenv.hostPlatform stdenv.targetPlatform "AMDGPU" ]
+, enableExperimentalTargets ? [ "WebAssembly" ]
 , enablePFM ? !stdenv.isDarwin
 }:
 
@@ -89,7 +90,7 @@ in stdenv.mkDerivation (rec {
     "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.targetPlatform.config}"
     "-DLLVM_TARGETS_TO_BUILD=${llvmBackendList enableTargets}"
-    "-DLLVM_EXPERIMENTAL_TARGETS_TO_BUILD=WebAssembly"
+    "-DLLVM_EXPERIMENTAL_TARGETS_TO_BUILD=${llvmBackendList enableExperimentalTargets}"
     "-DLLVM_ENABLE_DUMP=ON"
   ] ++ optionals enableSharedLibraries [
     "-DLLVM_LINK_LLVM_DYLIB=ON"
