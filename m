From: "Luna Schwalbe" <dev@luna.gl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm: enable zstd support
Date: Sat, 18 Jul 2026 10:06:46 +0000
Message-ID: <543183.patch.c307e94bdda1@nixpkgs.nixlore.dev>
In-Reply-To: <543183@nixpkgs.nixlore.dev>
References: <543183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543183/commits/c307e94bdda1a04e2ec77cda316d0164dd1cc042
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 663ab44f7af5..e27678ceda9b 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -21,6 +21,7 @@
   version,
   release_version,
   zlib,
+  zstd,
   which,
   sysctl,
   buildLlvmPackages,
@@ -293,6 +294,7 @@ stdenv.mkDerivation (
     propagatedBuildInputs = [
       ncurses
       zlib
+      zstd
     ];
 
     nativeCheckInputs = [
@@ -517,6 +519,7 @@ stdenv.mkDerivation (
         (lib.cmakeBool "LLVM_ENABLE_PIC" false)
         (lib.cmakeBool "CMAKE_SKIP_INSTALL_RPATH" true)
         (lib.cmakeBool "LLVM_BUILD_STATIC" true)
+        (lib.cmakeBool "LLVM_USE_STATIC_ZSTD" true)
         # libxml2 needs to be disabled because the LLVM build system ignores its .la
         # file and doesn't link zlib as well.
         # https://github.com/ClangBuiltLinux/tc-build/issues/150#issuecomment-845418812
