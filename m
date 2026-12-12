From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] ghc: use ld.bfd instead of gold
Date: Sat, 12 Dec 2026 15:20:10 +0000
Message-ID: <601400.patch.26422e9775c0@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/26422e9775c0e108188828d3ad995e407bcc20ea
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152010.fOAGVrPRRvH1QzqtSW9uXhgbVH6Af-eULBvZGWwxRHA@z>

gold was deprecated in GNU binutils 2.44 (February 2025), and binutils
2.46 fixed an issue GHC had with ld.bfd regarding --gc-sections
(Bugzilla issue 33530). So now we can safely use it.

32-bit ARM still doesn't work with ld.bfd, so a follow-up will be needed.

Also drop the LD=ld.gold workaround from the 9.0.2 and 9.8.4 binary
bootstraps: there are no 32-bit ARM bindists for them.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 doc/release-notes/rl-2705.section.md          |  2 ++
 .../compilers/ghc/9.0.2-binary.nix            |  3 ---
 .../compilers/ghc/9.8.4-binary.nix            |  3 ---
 .../compilers/ghc/common-hadrian.nix          | 24 +++----------------
 .../ghc/common-make-native-bignum.nix         | 24 +++----------------
 5 files changed, 8 insertions(+), 48 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0fb558162d63..3b8ea0a85a50 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -79,6 +79,8 @@
 
 - `zoom-us`'s `*XdgDesktopPortalSupport` arguments are deprecated in favor of `targetPkgs`.
 
+- GHC no longer uses the deprecated gold linker on certain GNU platforms. It now always uses the platform's default linker.
+
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
 
 ## Nixpkgs Library {#sec-nixpkgs-release-27.05-lib}
diff --git a/pkgs/development/compilers/ghc/9.0.2-binary.nix b/pkgs/development/compilers/ghc/9.0.2-binary.nix
index 62ad743db4ca..f0e943da0a1c 100644
--- a/pkgs/development/compilers/ghc/9.0.2-binary.nix
+++ b/pkgs/development/compilers/ghc/9.0.2-binary.nix
@@ -326,9 +326,6 @@ stdenv.mkDerivation {
             --interpreter ${stdenv.cc.bintools.dynamicLinker} {} \;
       '';
 
-  # fix for `configure: error: Your linker is affected by binutils #16177`
-  preConfigure = lib.optionalString stdenv.targetPlatform.isAarch32 "LD=ld.gold";
-
   configurePlatforms = [ ];
   configureFlags = [
     "--with-gmp-includes=${lib.getDev gmpUsed}/include"
diff --git a/pkgs/development/compilers/ghc/9.8.4-binary.nix b/pkgs/development/compilers/ghc/9.8.4-binary.nix
index 50fb1be83bfa..7984b5e9a36c 100644
--- a/pkgs/development/compilers/ghc/9.8.4-binary.nix
+++ b/pkgs/development/compilers/ghc/9.8.4-binary.nix
@@ -296,9 +296,6 @@ stdenv.mkDerivation {
             --interpreter ${stdenv.cc.bintools.dynamicLinker} {} \;
       '';
 
-  # fix for `configure: error: Your linker is affected by binutils #16177`
-  preConfigure = lib.optionalString stdenv.targetPlatform.isAarch32 "LD=ld.gold";
-
   # Patch shebangs in mk/ scripts that are executed during install.
   # Without this, they may invoke the host /bin/sh, which is impurely
   # mounted into the build environment by Nix.
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 4fcdf3f1e462..888554c56714 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -475,7 +475,6 @@ let
           objdump = cc.bintools;
 
           ld = cc.bintools;
-          "ld.gold" = cc.bintools;
 
           windres = cc.bintools;
 
@@ -502,17 +501,6 @@ let
   # targetPrefix aware lib.getExe'
   getToolExe = drv: name: lib.getExe' drv "${drv.targetPrefix or ""}${name}";
 
-  # Use gold either following the default, or to avoid the BFD linker due to some bugs / perf issues.
-  # But we cannot avoid BFD when using musl libc due to https://sourceware.org/bugzilla/show_bug.cgi?id=23856
-  # see #84670 and #49071 for more background.
-  useLdGold =
-    targetPlatform.linker == "gold"
-    || (
-      targetPlatform.linker == "bfd"
-      && (targetCC.bintools.bintools.hasGold or false)
-      && !targetPlatform.isMusl
-    );
-
   # Makes debugging easier to see which variant is at play in `nix-store -q --tree`.
   variantSuffix = lib.concatStrings [
     (lib.optionalString stdenv.hostPlatform.isMusl "-musl")
@@ -582,8 +570,7 @@ stdenv.mkDerivation (
       # the *host* tools.
       export CC="${toolPath "cc" targetCC}"
       export CXX="${toolPath "c++" targetCC}"
-      # Use gold to work around https://sourceware.org/bugzilla/show_bug.cgi?id=16177
-      export LD="${toolPath "ld${lib.optionalString useLdGold ".gold"}" targetCC}"
+      export LD="${toolPath "ld" targetCC}"
       export AS="${toolPath "as" targetCC}"
       export AR="${toolPath "ar" targetCC}"
       export NM="${toolPath "nm" targetCC}"
@@ -724,11 +711,6 @@ stdenv.mkDerivation (
     ++ lib.optionals (targetPlatform != hostPlatform) [
       "--enable-bootstrap-with-devel-snapshot"
     ]
-    ++ lib.optionals useLdGold [
-      "CFLAGS=-fuse-ld=gold"
-      "CONF_GCC_LINKER_OPTS_STAGE1=-fuse-ld=gold"
-      "CONF_GCC_LINKER_OPTS_STAGE2=-fuse-ld=gold"
-    ]
     ++ lib.optionals disableLargeAddressSpace [
       "--disable-large-address-space"
     ]
@@ -879,8 +861,8 @@ stdenv.mkDerivation (
         "C compiler command" "${toolPath "cc" installCC}" \
         "Haskell CPP command" "${toolPath "cc" installCC}" \
         "C++ compiler command" "${toolPath "c++" installCC}" \
-        "ld command" "${toolPath "ld${lib.optionalString useLdGold ".gold"}" installCC}" \
-        "Merge objects command" "${toolPath "ld${lib.optionalString useLdGold ".gold"}" installCC}" \
+        "ld command" "${toolPath "ld" installCC}" \
+        "Merge objects command" "${toolPath "ld" installCC}" \
         "ar command" "${toolPath "ar" installCC}" \
         "ranlib command" "${toolPath "ranlib" installCC}"
     ''
diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
index dff119b34bbd..ec421f5235fb 100644
--- a/pkgs/development/compilers/ghc/common-make-native-bignum.nix
+++ b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
@@ -203,7 +203,6 @@ let
           objdump = cc.bintools;
 
           ld = cc.bintools;
-          "ld.gold" = cc.bintools;
 
           otool = cc.bintools.bintools;
 
@@ -228,17 +227,6 @@ let
   # targetPrefix aware lib.getExe'
   getToolExe = drv: name: lib.getExe' drv "${drv.targetPrefix or ""}${name}";
 
-  # Use gold either following the default, or to avoid the BFD linker due to some bugs / perf issues.
-  # But we cannot avoid BFD when using musl libc due to https://sourceware.org/bugzilla/show_bug.cgi?id=23856
-  # see #84670 and #49071 for more background.
-  useLdGold =
-    targetPlatform.linker == "gold"
-    || (
-      targetPlatform.linker == "bfd"
-      && (targetCC.bintools.bintools.hasGold or false)
-      && !targetPlatform.isMusl
-    );
-
   # Makes debugging easier to see which variant is at play in `nix-store -q --tree`.
   variantSuffix = lib.concatStrings [
     (lib.optionalString stdenv.hostPlatform.isMusl "-musl")
@@ -424,8 +412,7 @@ stdenv.mkDerivation (
       # the *host* tools.
       export CC="${toolPath "cc" targetCC}"
       export CXX="${toolPath "c++" targetCC}"
-      # Use gold to work around https://sourceware.org/bugzilla/show_bug.cgi?id=16177
-      export LD="${toolPath "ld${lib.optionalString useLdGold ".gold"}" targetCC}"
+      export LD="${toolPath "ld" targetCC}"
       export AS="${toolPath "as" targetCC}"
       export AR="${toolPath "ar" targetCC}"
       export NM="${toolPath "nm" targetCC}"
@@ -546,11 +533,6 @@ stdenv.mkDerivation (
     ++ lib.optionals (targetPlatform != hostPlatform) [
       "--enable-bootstrap-with-devel-snapshot"
     ]
-    ++ lib.optionals useLdGold [
-      "CFLAGS=-fuse-ld=gold"
-      "CONF_GCC_LINKER_OPTS_STAGE1=-fuse-ld=gold"
-      "CONF_GCC_LINKER_OPTS_STAGE2=-fuse-ld=gold"
-    ]
     ++ lib.optionals disableLargeAddressSpace [
       "--disable-large-address-space"
     ]
@@ -646,8 +628,8 @@ stdenv.mkDerivation (
         "C compiler command" "${toolPath "cc" installCC}" \
         "Haskell CPP command" "${toolPath "cc" installCC}" \
         "C++ compiler command" "${toolPath "c++" installCC}" \
-        "ld command" "${toolPath "ld${lib.optionalString useLdGold ".gold"}" installCC}" \
-        "Merge objects command" "${toolPath "ld${lib.optionalString useLdGold ".gold"}" installCC}" \
+        "ld command" "${toolPath "ld" installCC}" \
+        "Merge objects command" "${toolPath "ld" installCC}" \
         "ar command" "${toolPath "ar" installCC}" \
         "ranlib command" "${toolPath "ranlib" installCC}"
     ''
