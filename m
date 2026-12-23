From: "Jan" <jan.a.mueller@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.llvm: don't leak NIX_BUILD_CORES into LLVMConfig.cmake
Date: Wed, 23 Dec 2026 18:06:18 +0000
Message-ID: <606567.patch.52a15de9b0e8@nixpkgs.nixlore.dev>
In-Reply-To: <606567@nixpkgs.nixlore.dev>
References: <606567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606567/commits/52a15de9b0e8c4c3a71ed9fee13edbad191cbd32
X-GitHub-Login: raumfisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/llvm/default.nix          | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 1ee5a25137fd..5c6d958368f9 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -403,13 +403,6 @@ stdenv.mkDerivation (
         patchShebangs test/BugPoint/compile-custom.ll.py
       '';
 
-    # Workaround for configure flags that need to have spaces
-    preConfigure = ''
-      cmakeFlagsArray+=(
-        -DLLVM_LIT_ARGS="--verbose -j''${NIX_BUILD_CORES}"
-      )
-    '';
-
     # Defensive check: some paths (that we make symlinks to) depend on the release
     # version, for example:
     #  - https://github.com/llvm/llvm-project/blob/406bde9a15136254f2b10d9ef3a42033b3cb1b16/clang/lib/Headers/CMakeLists.txt#L185
@@ -490,6 +483,7 @@ stdenv.mkDerivation (
         (lib.cmakeBool "LLVM_ENABLE_DUMP" true)
         (lib.cmakeBool "LLVM_ENABLE_TERMINFO" enableTerminfo)
         (lib.cmakeBool "LLVM_INCLUDE_TESTS" finalAttrs.finalPackage.doCheck)
+        (lib.cmakeFeature "LLVM_LIT_ARGS" "--verbose")
       ]
       ++ optionals stdenv.hostPlatform.isStatic [
         # Disables building of shared libs, -fPIC is still injected by cc-wrapper
@@ -604,6 +598,11 @@ stdenv.mkDerivation (
 
     checkTarget = "check-all";
 
+    # Limit lit to NIX_BUILD_CORES here in preCheck, as LLVM_LIT_ARGS ends up in LLVMConfig.cmake:
+    preCheck = ''
+      export LIT_OPTS="-j$NIX_BUILD_CORES"
+    '';
+
     passthru = {
       # For the update script:
       inherit monorepoSrc;
