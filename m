From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] haskell.compiler.ghc9103DebianBinary: fix loongarch64-linux build
Date: Fri, 25 Dec 2026 14:23:56 +0000
Message-ID: <607234.patch.0be7ec1c7ffe@nixpkgs.nixlore.dev>
In-Reply-To: <607234@nixpkgs.nixlore.dev>
References: <607234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607234/commits/0be7ec1c7ffe524c4331d7f1b85b3ae03fb69650
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/ghc/9.10.3-debian-binary.nix    | 22 ++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/9.10.3-debian-binary.nix b/pkgs/development/compilers/ghc/9.10.3-debian-binary.nix
index 69dcac14eb15..a36d0087a37b 100644
--- a/pkgs/development/compilers/ghc/9.10.3-debian-binary.nix
+++ b/pkgs/development/compilers/ghc/9.10.3-debian-binary.nix
@@ -24,6 +24,12 @@ let
 
   useLLVM = !(import ./common-have-ncg.nix { inherit lib stdenv version; });
 
+  # The binaries uses 16 KiB page size, while PatchELF defaults to 64 KiB. Not sure why...
+  patchelfFlags = lib.optionals stdenv.hostPlatform.isLoongArch64 [
+    "--page-size"
+    "16384"
+  ];
+
   # GHC upstream doesn't release bindist tarballs for some platforms.
   # We're using Debian's binary package, and patching it into a usable-in-Nixpkgs state.
   ghcDebs = {
@@ -222,7 +228,7 @@ stdenv.mkDerivation (finalAttrs: {
     +
       # Rename needed libraries and binaries, fix interpreter
       lib.optionalString stdenv.hostPlatform.isLinux ''
-        find . -type f -executable -exec patchelf \
+        find . -type f -executable -exec patchelf ${lib.escapeShellArgs patchelfFlags} \
             --interpreter ${stdenv.cc.bintools.dynamicLinker} {} \;
       '';
 
@@ -272,11 +278,21 @@ stdenv.mkDerivation (finalAttrs: {
       substituteInPlace $out/lib/ghc/lib/settings \
         --replace-fail ${debUsed.toolPrefix}gcc gcc \
         --replace-fail ${debUsed.toolPrefix}g++ g++ \
-        --replace-fail /usr/bin/${debUsed.toolPrefix}ld ld \
+        --replace-warn /usr/bin/${debUsed.toolPrefix}ld ld \
         --replace-fail ${debUsed.toolPrefix}ar ar \
         --replace-fail ${debUsed.toolPrefix}ranlib ranlib \
         --replace-fail llc-21 llc \
         --replace-fail opt-21 opt
+    ''
+    # Debian switched to LLVM's assembler and linker on loongarch64-linux since 9.10.3-4.
+    # We patch the settings to use GCC's equivalents instead.
+    + lib.optionalString stdenv.hostPlatform.isLoongArch64 ''
+      substituteInPlace "$out/lib/ghc/lib/settings" \
+        --replace-fail "clang-21" "gcc" \
+        --replace-fail "/usr/bin/ld.lld" "ld"
+
+      substituteInPlace "$out/lib/ghc/lib/settings" "$out/bin/hsc2hs-ghc-${version}" \
+        --replace-fail "-fuse-ld=lld " ""
     '';
 
   # On Linux, use patchelf to modify the executables so that they can
@@ -297,7 +313,7 @@ stdenv.mkDerivation (finalAttrs: {
         for p in $(find "$out/lib" -type f -executable); do
           if isELF "$p"; then
             echo "Patchelfing $p"
-            patchelf --set-rpath "\$ORIGIN:\$ORIGIN/../.." $p
+            patchelf ${lib.escapeShellArgs patchelfFlags} --set-rpath "\$ORIGIN:\$ORIGIN/../.." $p
           fi
         done
       ''
