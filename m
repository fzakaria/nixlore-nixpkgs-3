From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.compiler-rt-libc: disable arm optimized fp
Date: Sat, 26 Dec 2026 20:32:44 +0000
Message-ID: <607760.patch.ad8b5a0fdad3@nixpkgs.nixlore.dev>
In-Reply-To: <607760@nixpkgs.nixlore.dev>
References: <607760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607760/commits/ad8b5a0fdad3a60b8cdbecbd4073ded2d02b4a10
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/compiler-rt/default.nix        | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index ee2a2e8fb9ff..97c59fab4799 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -184,6 +184,15 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "COMPILER_RT_DEFAULT_TARGET_ONLY" true)
     (lib.cmakeFeature "CMAKE_C_COMPILER_TARGET" stdenv.hostPlatform.config)
     (lib.cmakeFeature "CMAKE_ASM_COMPILER_TARGET" stdenv.hostPlatform.config)
+    # On 32-bit Arm the optimized FP assembly only assembles with clang's
+    # integrated assembler, not GNU as:
+    #
+    #   arm/divdf3.S:166: Error: syntax error --
+    #     `ldr r6,=(.L_reciptbl-0x80)-(.L_get_reciptbl+8)'
+    #
+    # Opting out is documented upstream in
+    # https://github.com/llvm/llvm-project/pull/161546
+    (lib.cmakeBool "COMPILER_RT_ARM_OPTIMIZED_FP" (!stdenv.hostPlatform.isAarch32 || stdenv.cc.isClang))
   ]
   ++ lib.optionals (useLLVM && haveLibc && stdenv.cc.libcxx == libcxx) [
     (lib.cmakeFeature "SANITIZER_CXX_ABI" "libcxxabi")
