From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] haskell: Split boot libraries into individual outputs
Date: Thu, 05 Jul 2018 13:41:21 +0000
Message-ID: <43070.patch.66e1ce250161@nixpkgs.nixlore.dev>
In-Reply-To: <43070@nixpkgs.nixlore.dev>
References: <43070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43070/commits/66e1ce2501610774100633f7e89c28a6cca13777
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/ghc/7.10.3-binary.nix           | 21 +++++++++++
 pkgs/development/compilers/ghc/7.10.3.nix     | 25 +++++++++++--
 pkgs/development/compilers/ghc/8.0.2.nix      | 26 ++++++++++++--
 .../compilers/ghc/8.2.1-binary.nix            | 22 ++++++++++++
 pkgs/development/compilers/ghc/8.2.2.nix      | 26 ++++++++++++--
 pkgs/development/compilers/ghc/8.4.3.nix      | 27 ++++++++++++--
 pkgs/development/compilers/ghc/8.6.1.nix      | 23 +++++++++++-
 pkgs/development/compilers/ghc/head.nix       | 27 ++++++++++++--
 .../configuration-ghc-7.10.x.nix              | 29 ---------------
 .../configuration-ghc-8.0.x.nix               | 28 ---------------
 .../configuration-ghc-8.2.x.nix               | 29 ---------------
 .../configuration-ghc-8.4.x.nix               | 35 -------------------
 .../configuration-ghc-8.6.x.nix               | 34 ------------------
 .../configuration-ghc-head.nix                | 30 ----------------
 pkgs/development/haskell-modules/lib.nix      |  4 +++
 .../haskell-modules/make-package-set.nix      | 31 ++++++++--------
 pkgs/top-level/haskell-packages.nix           | 14 ++++++--
 17 files changed, 219 insertions(+), 212 deletions(-)

diff --git a/pkgs/development/compilers/ghc/7.10.3-binary.nix b/pkgs/development/compilers/ghc/7.10.3-binary.nix
index 53693ff50521..5ebdc23725fe 100644
--- a/pkgs/development/compilers/ghc/7.10.3-binary.nix
+++ b/pkgs/development/compilers/ghc/7.10.3-binary.nix
@@ -1,4 +1,5 @@
 { stdenv
+, haskellLib
 , fetchurl, perl
 , ncurses5, gmp, libiconv
 , gcc, llvm_35
@@ -15,6 +16,16 @@ let
   libEnvVar = stdenv.lib.optionalString stdenv.hostPlatform.isDarwin "DY"
     + "LD_LIBRARY_PATH";
 
+  bootPackages = [
+    "Cabal" "array" "base" "bin-package-db" "binary" "bytestring"
+    "containers" "deepseq" "directory" "filepath" /*"ghc"*/ "ghc-prim"
+    "haskeline" "hoopl" "hpc" "integer-gmp" "pretty" "process"
+    "rts" "template-haskell" "terminfo" "time" "transformers" "unix"
+    "xhtml"
+  ];
+
+  inherit (haskellLib) toOutputName;
+
 in
 
 stdenv.mkDerivation rec {
@@ -42,6 +53,7 @@ stdenv.mkDerivation rec {
   }.${stdenv.hostPlatform.system}
     or (throw "cannot bootstrap GHC on this platform"));
 
+  outputs = [ "out" ] ++ map toOutputName bootPackages;
   nativeBuildInputs = [ perl ];
   buildInputs = stdenv.lib.optionals stdenv.targetPlatform.isAarch32 [ llvm_35 ];
 
@@ -115,6 +127,14 @@ stdenv.mkDerivation rec {
   # calls install-strip ...
   dontBuild = true;
 
+  postInstall = stdenv.lib.concatMapStringsSep "\n" (lib: ''
+    libOut="''$${toOutputName lib}"
+    libConfDir="$libOut/lib/ghc-${version}/package.conf.d"
+    mkdir -p "$libConfDir"
+    find "$out/lib/ghc-${version}/package.conf.d/" -regex '.*/${lib}-[0-9.]*.conf' -exec \
+      mv {} "$libConfDir"/ \;
+  '') bootPackages;
+
   # On Linux, use patchelf to modify the executables so that they can
   # find editline/gmp.
   preFixup = stdenv.lib.optionalString stdenv.isLinux ''
@@ -154,6 +174,7 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = {
+    inherit bootPackages;
     targetPrefix = "";
     enableShared = true;
   };
diff --git a/pkgs/development/compilers/ghc/7.10.3.nix b/pkgs/development/compilers/ghc/7.10.3.nix
index 2a906d918aa3..37f34f588054 100644
--- a/pkgs/development/compilers/ghc/7.10.3.nix
+++ b/pkgs/development/compilers/ghc/7.10.3.nix
@@ -1,5 +1,6 @@
 { stdenv, targetPackages
 , buildPlatform, hostPlatform, targetPlatform
+, haskellLib
 
 # build-tools
 , bootPkgs, hscolour
@@ -38,6 +39,16 @@ let
     (targetPlatform != hostPlatform)
     "${targetPlatform.config}-";
 
+  bootPackages = [
+    "Cabal" "array" "base" "bin-package-db" "binary" "bytestring"
+    "containers" "deepseq" "directory" "filepath" /*"ghc"*/ "ghc-prim"
+    "haskeline" "hoopl" "hpc" "integer-gmp" "pretty" "process"
+    "rts" "template-haskell" "terminfo" "time" "transformers" "unix"
+    "xhtml"
+  ];
+
+  inherit (haskellLib) toOutputName;
+
   docFixes = fetchurl {
     url = "https://downloads.haskell.org/~ghc/7.10.3/ghc-7.10.3a.patch";
     sha256 = "1j45z4kcd3w1rzm4hapap2xc16bbh942qnzzdbdjcwqznsccznf0";
@@ -84,7 +95,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  outputs = [ "out" "doc" ];
+  outputs = [ "out" "doc" ] ++ map toOutputName bootPackages;
 
   patches = [
     docFixes
@@ -162,6 +173,14 @@ stdenv.mkDerivation rec {
   hardeningDisable = [ "format" ];
 
   postInstall = ''
+    # Make boot packages usable as individual dependencies
+  '' + stdenv.lib.concatMapStringsSep "\n" (lib: ''
+    libOut="''$${toOutputName lib}"
+    libConfDir="$libOut/lib/ghc-${version}/package.conf.d"
+    mkdir -p "$libConfDir"
+    find "$out/lib/ghc-${version}/package.conf.d/" -regex '.*/${lib}-[0-9.]*.conf' -exec \
+      mv {} "$libConfDir"/ \;
+  '') bootPackages + ''
     # Install the bash completion file.
     install -D -m 444 utils/completion/ghc.bash $out/share/bash-completion/completions/${targetPrefix}ghc
 
@@ -174,7 +193,9 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = {
-    inherit bootPkgs targetPrefix;
+    inherit bootPackages;
+    inherit bootPkgs;
+    inherit targetPrefix;
 
     inherit llvmPackages;
     inherit enableShared;
diff --git a/pkgs/development/compilers/ghc/8.0.2.nix b/pkgs/development/compilers/ghc/8.0.2.nix
index 8062e93df549..aa9c9f3cc72c 100644
--- a/pkgs/development/compilers/ghc/8.0.2.nix
+++ b/pkgs/development/compilers/ghc/8.0.2.nix
@@ -1,5 +1,6 @@
 { stdenv, targetPackages
 , buildPlatform, hostPlatform, targetPlatform
+, haskellLib
 
 # build-tools
 , bootPkgs, hscolour
@@ -37,6 +38,16 @@ let
     (targetPlatform != hostPlatform)
     "${targetPlatform.config}-";
 
+  bootPackages = [
+    "Cabal" "array" "base" "binary" "bytestring" "containers"
+    "deepseq" "directory" "filepath" /*"ghc"*/ "ghc-boot" "ghc-boot-th"
+    "ghc-prim" "ghci" "haskeline" "hoopl" "hpc" "integer-gmp"
+    "pretty" "process" "rts" "template-haskell" "terminfo" "time"
+    "transformers" "unix" "xhtml"
+  ];
+
+  inherit (haskellLib) toOutputName;
+
   buildMK = ''
     BuildFlavour = ${ghcFlavour}
     ifneq \"\$(BuildFlavour)\" \"\"
@@ -78,7 +89,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  outputs = [ "out" "man" "doc" ];
+  outputs = [ "out" "man" "doc" ] ++ map toOutputName bootPackages;
 
   patches = [
     ./ghc-gold-linker.patch
@@ -168,6 +179,15 @@ stdenv.mkDerivation rec {
       paxmark m "$bin"
     done
 
+    # Make boot packages usable as individual dependencies
+  '' + stdenv.lib.concatMapStringsSep "\n" (lib: ''
+    libOut="''$${toOutputName lib}"
+    libConfDir="$libOut/lib/ghc-${version}/package.conf.d"
+    mkdir -p "$libConfDir"
+    find "$out/lib/ghc-${version}/package.conf.d/" -regex '.*/${lib}-[0-9.]*.conf' -exec \
+      mv {} "$libConfDir"/ \;
+  '') bootPackages + ''
+
     # Install the bash completion file.
     install -D -m 444 utils/completion/ghc.bash $out/share/bash-completion/completions/${targetPrefix}ghc
 
@@ -180,7 +200,9 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = {
-    inherit bootPkgs targetPrefix;
+    inherit bootPackages;
+    inherit bootPkgs;
+    inherit targetPrefix;
 
     inherit llvmPackages;
     inherit enableShared;
diff --git a/pkgs/development/compilers/ghc/8.2.1-binary.nix b/pkgs/development/compilers/ghc/8.2.1-binary.nix
index 9bd7dfcb9fc1..2ee9142891f7 100644
--- a/pkgs/development/compilers/ghc/8.2.1-binary.nix
+++ b/pkgs/development/compilers/ghc/8.2.1-binary.nix
@@ -1,4 +1,5 @@
 { stdenv
+, haskellLib
 , fetchurl, perl, gcc, llvm_39
 , ncurses5, gmp, libiconv
 }:
@@ -14,6 +15,16 @@ let
   libEnvVar = stdenv.lib.optionalString stdenv.hostPlatform.isDarwin "DY"
     + "LD_LIBRARY_PATH";
 
+  bootPackages = [
+    "Cabal" "array" "base" "binary" "bytestring" "containers"
+    "deepseq" "directory" "filepath" /*"ghc"*/ "ghc-boot" "ghc-boot-th"
+    "ghc-compact" "ghc-prim" "ghci" "haskeline" "hoopl" "hpc"
+    "integer-gmp" "pretty" "process" "rts" "template-haskell" "terminfo"
+    "time" "transformers" "unix" "xhtml"
+  ];
+
+  inherit (haskellLib) toOutputName;
+
 in
 
 stdenv.mkDerivation rec {
@@ -45,6 +56,8 @@ stdenv.mkDerivation rec {
   }.${stdenv.hostPlatform.system}
     or (throw "cannot bootstrap GHC on this platform"));
 
+  outputs = [ "out" ] ++ map toOutputName bootPackages;
+
   nativeBuildInputs = [ perl ];
   buildInputs = stdenv.lib.optionals (stdenv.targetPlatform.isAarch32 || stdenv.targetPlatform.isAarch64) [ llvm_39 ];
 
@@ -117,6 +130,14 @@ stdenv.mkDerivation rec {
   # calls install-strip ...
   dontBuild = true;
 
+  postInstall = stdenv.lib.concatMapStringsSep "\n" (lib: ''
+    libOut="''$${toOutputName lib}"
+    libConfDir="$libOut/lib/ghc-${version}/package.conf.d"
+    mkdir -p "$libConfDir"
+    find "$out/lib/ghc-${version}/package.conf.d/" -regex '.*/${lib}-[0-9.]*.conf' -exec \
+      mv {} "$libConfDir"/ \;
+  '') bootPackages;
+
   # On Linux, use patchelf to modify the executables so that they can
   # find editline/gmp.
   preFixup = stdenv.lib.optionalString stdenv.isLinux ''
@@ -156,6 +177,7 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = {
+    inherit bootPackages;
     targetPrefix = "";
     enableShared = true;
   };
diff --git a/pkgs/development/compilers/ghc/8.2.2.nix b/pkgs/development/compilers/ghc/8.2.2.nix
index fefd07b12043..d8b3f613e1eb 100644
--- a/pkgs/development/compilers/ghc/8.2.2.nix
+++ b/pkgs/development/compilers/ghc/8.2.2.nix
@@ -1,5 +1,6 @@
 { stdenv, targetPackages
 , buildPlatform, hostPlatform, targetPlatform
+, haskellLib
 
 # build-tools
 , bootPkgs, alex, happy, hscolour
@@ -42,6 +43,16 @@ let
     (targetPlatform != hostPlatform)
     "${targetPlatform.config}-";
 
+  bootPackages = [
+    "Cabal" "array" "base" "binary" "bytestring" "containers"
+    "deepseq" "directory" "filepath" /*"ghc"*/ "ghc-boot" "ghc-boot-th"
+    "ghc-compact" "ghc-prim" "ghci" "haskeline" "hoopl" "hpc"
+    "integer-gmp" "pretty" "process" "rts" "template-haskell" "terminfo"
+    "time" "transformers" "unix" "xhtml"
+  ];
+
+  inherit (haskellLib) toOutputName;
+
   buildMK = ''
     BuildFlavour = ${ghcFlavour}
     ifneq \"\$(BuildFlavour)\" \"\"
@@ -88,7 +99,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  outputs = [ "out" "doc" ];
+  outputs = [ "out" "doc" ] ++ map toOutputName bootPackages;
 
   patches = [
     (fetchpatch { # Fix STRIP to be substituted from configure
@@ -209,6 +220,15 @@ stdenv.mkDerivation rec {
       paxmark m "$bin"
     done
 
+    # Make boot packages usable as individual dependencies
+  '' + stdenv.lib.concatMapStringsSep "\n" (lib: ''
+    libOut="''$${toOutputName lib}"
+    libConfDir="$libOut/lib/ghc-${version}/package.conf.d"
+    mkdir -p "$libConfDir"
+    find "$out/lib/ghc-${version}/package.conf.d/" -regex '.*/${lib}-[0-9.]*.conf' -exec \
+      mv {} "$libConfDir"/ \;
+  '') bootPackages + ''
+
     # Install the bash completion file.
     install -D -m 444 utils/completion/ghc.bash $out/share/bash-completion/completions/${targetPrefix}ghc
 
@@ -221,7 +241,9 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = {
-    inherit bootPkgs targetPrefix;
+    inherit bootPackages;
+    inherit bootPkgs;
+    inherit targetPrefix;
 
     inherit llvmPackages;
     inherit enableShared;
diff --git a/pkgs/development/compilers/ghc/8.4.3.nix b/pkgs/development/compilers/ghc/8.4.3.nix
index 0f5a43d57eda..ea6bb9a758fb 100644
--- a/pkgs/development/compilers/ghc/8.4.3.nix
+++ b/pkgs/development/compilers/ghc/8.4.3.nix
@@ -1,5 +1,6 @@
 { stdenv, targetPackages
 , buildPlatform, hostPlatform, targetPlatform
+, haskellLib
 
 # build-tools
 , bootPkgs, alex, happy, hscolour
@@ -40,6 +41,17 @@ let
     (targetPlatform != hostPlatform)
     "${targetPlatform.config}-";
 
+  bootPackages = [
+    "Cabal" "array" "base" "binary" "bytestring" "containers"
+    "deepseq" "directory" "filepath" /*"ghc"*/ "ghc-boot" "ghc-boot-th"
+    "ghc-compact" "ghc-prim" "ghci" "haskeline" "hpc" "integer-gmp"
+    "mtl" "parsec" "pretty" "process" "rts" "stm"
+    "template-haskell" "terminfo" "text" "time" "transformers" "unix"
+    "xhtml"
+  ];
+
+  inherit (haskellLib) toOutputName;
+
   buildMK = ''
     BuildFlavour = ${ghcFlavour}
     ifneq \"\$(BuildFlavour)\" \"\"
@@ -86,7 +98,7 @@ stdenv.mkDerivation (rec {
 
   enableParallelBuilding = true;
 
-  outputs = [ "out" "doc" ];
+  outputs = [ "out" "doc" ] ++ map toOutputName bootPackages;
 
   patches = [(fetchpatch {
     url = "https://git.haskell.org/hsc2hs.git/patch/738f3666c878ee9e79c3d5e819ef8b3460288edf";
@@ -181,6 +193,15 @@ stdenv.mkDerivation (rec {
       paxmark m "$bin"
     done
 
+    # Make boot packages usable as individual dependencies
+  '' + stdenv.lib.concatMapStringsSep "\n" (lib: ''
+    libOut="''$${toOutputName lib}"
+    libConfDir="$libOut/lib/ghc-${version}/package.conf.d"
+    mkdir -p "$libConfDir"
+    find "$out/lib/ghc-${version}/package.conf.d/" -regex '.*/${lib}-[0-9.]*.conf' -exec \
+      mv {} "$libConfDir"/ \;
+  '') bootPackages + ''
+
     # Install the bash completion file.
     install -D -m 444 utils/completion/ghc.bash $out/share/bash-completion/completions/${targetPrefix}ghc
 
@@ -193,7 +214,9 @@ stdenv.mkDerivation (rec {
   '';
 
   passthru = {
-    inherit bootPkgs targetPrefix;
+    inherit bootPackages;
+    inherit bootPkgs;
+    inherit targetPrefix;
 
     inherit llvmPackages;
     inherit enableShared;
diff --git a/pkgs/development/compilers/ghc/8.6.1.nix b/pkgs/development/compilers/ghc/8.6.1.nix
index 51b79ed6bb11..4e8fbe3a6e6d 100644
--- a/pkgs/development/compilers/ghc/8.6.1.nix
+++ b/pkgs/development/compilers/ghc/8.6.1.nix
@@ -1,5 +1,6 @@
 { stdenv, targetPackages
 , buildPlatform, hostPlatform, targetPlatform
+, haskellLib
 
 # build-tools
 , bootPkgs, alex, happy, hscolour
@@ -40,6 +41,17 @@ let
     (targetPlatform != hostPlatform)
     "${targetPlatform.config}-";
 
+  bootPackages = [
+    "Cabal" "array" "base" "binary" "bytestring" "containers"
+    "deepseq" "directory" "filepath" /*"ghc"*/ "ghc-boot" "ghc-boot-th"
+    "ghc-compact" "ghc-heap" "ghc-prim" "ghci" "haskeline" "hpc"
+    "integer-gmp" "mtl" "parsec" "pretty" "process" "rts"
+    "stm" "template-haskell" "terminfo" "text" "time" "transformers"
+    "unix" "xhtml"
+  ];
+
+  inherit (haskellLib) toOutputName;
+
   buildMK = ''
     BuildFlavour = ${ghcFlavour}
     ifneq \"\$(BuildFlavour)\" \"\"
@@ -86,7 +98,7 @@ stdenv.mkDerivation (rec {
 
   enableParallelBuilding = true;
 
-  outputs = [ "out" "doc" ];
+  outputs = [ "out" "doc" ] ++ map toOutputName bootPackages;
 
   patches = stdenv.lib.optional stdenv.isDarwin ./backport-dylib-command-size-limit.patch;
 
@@ -175,6 +187,15 @@ stdenv.mkDerivation (rec {
       paxmark m "$bin"
     done
 
+    # Make boot packages usable as individual dependencies
+  '' + stdenv.lib.concatMapStringsSep "\n" (lib: ''
+    libOut="''$${toOutputName lib}"
+    libConfDir="$libOut/lib/ghc-${version}/package.conf.d"
+    mkdir -p "$libConfDir"
+    find "$out/lib/ghc-${version}/package.conf.d/" -regex '.*/${lib}-[0-9.]*.conf' -exec \
+      mv {} "$libConfDir"/ \;
+  '') bootPackages + ''
+
     # Install the bash completion file.
     install -D -m 444 utils/completion/ghc.bash $out/share/bash-completion/completions/${targetPrefix}ghc
 
diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
index 43e6473fc241..231d8dd8029f 100644
--- a/pkgs/development/compilers/ghc/head.nix
+++ b/pkgs/development/compilers/ghc/head.nix
@@ -1,5 +1,6 @@
 { stdenv, targetPackages
 , buildPlatform, hostPlatform, targetPlatform
+, haskellLib
 
 # build-tools
 , bootPkgs, alex, happy, hscolour
@@ -41,6 +42,17 @@ let
     (targetPlatform != hostPlatform)
     "${targetPlatform.config}-";
 
+  bootPackages = [
+    "Cabal" "array" "base" "binary" "bytestring" "containers"
+    "deepseq" "directory" "filepath" /*"ghc"*/ "ghc-boot" "ghc-boot-th"
+    "ghc-compact" "ghc-prim" "ghci" "haskeline" "hpc" "integer-gmp"
+    "mtl" "parsec" "pretty" "process" "rts" "stm"
+    "template-haskell" "terminfo" "text" "time" "transformers" "unix"
+    "xhtml"
+  ];
+
+  inherit (haskellLib) toOutputName;
+
   buildMK = ''
     BuildFlavour = ${ghcFlavour}
     ifneq \"\$(BuildFlavour)\" \"\"
@@ -89,7 +101,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  outputs = [ "out" "doc" ];
+  outputs = [ "out" "doc" ] ++ map toOutputName bootPackages;
 
   postPatch = "patchShebangs .";
 
@@ -177,6 +189,15 @@ stdenv.mkDerivation rec {
       paxmark m "$bin"
     done
 
+    # Make boot packages usable as individual dependencies
+  '' + stdenv.lib.concatMapStringsSep "\n" (lib: ''
+    libOut="''$${toOutputName lib}"
+    libConfDir="$libOut/lib/ghc-${version}/package.conf.d"
+    mkdir -p "$libConfDir"
+    find "$out/lib/ghc-${version}/package.conf.d/" -regex '.*/${lib}-[0-9.]*.conf' -exec \
+      mv {} "$libConfDir"/ \;
+  '') bootPackages + ''
+
     # Install the bash completion file.
     install -D -m 444 utils/completion/ghc.bash $out/share/bash-completion/completions/${targetPrefix}ghc
 
@@ -189,7 +210,9 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = {
-    inherit bootPkgs targetPrefix;
+    inherit bootPackages;
+    inherit bootPkgs;
+    inherit targetPrefix;
 
     inherit llvmPackages;
     inherit enableShared;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
index 15220c24b4f2..8f01804314a5 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
@@ -7,35 +7,6 @@ self: super: {
   # Suitable LLVM version.
   llvmPackages = pkgs.llvmPackages_35;
 
-  # Disable GHC 7.10.x core libraries.
-  array = null;
-  base = null;
-  binary = null;
-  bin-package-db = null;
-  bytestring = null;
-  Cabal = null;
-  containers = null;
-  deepseq = null;
-  directory = null;
-  filepath = null;
-  ghc-boot = null;
-  ghc-boot-th = null;
-  ghc-prim = null;
-  ghci = null;
-  haskeline = null;
-  hoopl = null;
-  hpc = null;
-  integer-gmp = null;
-  pretty = null;
-  process = null;
-  rts = null;
-  template-haskell = null;
-  terminfo = null;
-  time = null;
-  transformers = null;
-  unix = null;
-  xhtml = null;
-
   # Build jailbreak-cabal with the latest version of Cabal.
   jailbreak-cabal = super.jailbreak-cabal.override { Cabal = self.Cabal_1_24_2_0; };
 
diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
index 7924a39fa96d..60315563ab4b 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
@@ -7,34 +7,6 @@ self: super: {
   # Suitable LLVM version.
   llvmPackages = pkgs.llvmPackages_37;
 
-  # Disable GHC 8.0.x core libraries.
-  array = null;
-  base = null;
-  binary = null;
-  bytestring = null;
-  Cabal = null;
-  containers = null;
-  deepseq = null;
-  directory = null;
-  filepath = null;
-  ghc-boot = null;
-  ghc-boot-th = null;
-  ghc-prim = null;
-  ghci = null;
-  haskeline = null;
-  hoopl = null;
-  hpc = null;
-  integer-gmp = null;
-  pretty = null;
-  process = null;
-  rts = null;
-  template-haskell = null;
-  terminfo = null;
-  time = null;
-  transformers = null;
-  unix = null;
-  xhtml = null;
-
   # https://github.com/bmillwood/applicative-quoters/issues/6
   applicative-quoters = appendPatch super.applicative-quoters (pkgs.fetchpatch {
     url = "https://patch-diff.githubusercontent.com/raw/bmillwood/applicative-quoters/pull/7.patch";
diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
index 6ea2db37d21d..6c968624c8dd 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
@@ -7,35 +7,6 @@ self: super: {
   # Suitable LLVM version.
   llvmPackages = pkgs.llvmPackages_39;
 
-  # Disable GHC 8.2.x core libraries.
-  array = null;
-  base = null;
-  binary = null;
-  bytestring = null;
-  Cabal = null;
-  containers = null;
-  deepseq = null;
-  directory = null;
-  filepath = null;
-  ghc-boot = null;
-  ghc-boot-th = null;
-  ghc-compact = null;
-  ghc-prim = null;
-  ghci = null;
-  haskeline = null;
-  hoopl = null;
-  hpc = null;
-  integer-gmp = null;
-  pretty = null;
-  process = null;
-  rts = null;
-  template-haskell = null;
-  terminfo = null;
-  time = null;
-  transformers = null;
-  unix = null;
-  xhtml = null;
-
   # Make sure we can still build Cabal 1.x.
   Cabal_1_24_2_0 = overrideCabal super.Cabal_1_24_2_0 (drv: {
     prePatch = "sed -i -e 's/process.*< 1.5,/process,/g' Cabal.cabal";
diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix
index b9e8a2bb4725..cb5e5f1b778b 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix
@@ -7,41 +7,6 @@ self: super: {
   # Use the latest LLVM.
   inherit (pkgs) llvmPackages;
 
-  # Disable GHC 8.4.x core libraries.
-  array = null;
-  base = null;
-  binary = null;
-  bytestring = null;
-  Cabal = null;
-  containers = null;
-  deepseq = null;
-  directory = null;
-  filepath = null;
-  ghc-boot = null;
-  ghc-boot-th = null;
-  ghc-compact = null;
-  ghc-prim = null;
-  ghci = null;
-  haskeline = null;
-  hpc = null;
-  integer-gmp = null;
-  mtl = null;
-  parsec = null;
-  pretty = null;
-  process = null;
-  rts = null;
-  stm = null;
-  template-haskell = null;
-  terminfo = null;
-  text = null;
-  time = null;
-  transformers = null;
-  unix = null;
-  xhtml = null;
-
-  # Use to be a core-library, but no longer is since GHC 8.4.x.
-  hoopl = self.hoopl_3_10_2_2;
-
   doctest = dontCheck super.doctest_0_16_0;  # tests depend on very recent QuickCheck
   hackage-db = super.hackage-db_2_0_1;
 
diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
index bc540cbe36d6..53fb4c3b1440 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
@@ -7,40 +7,6 @@ self: super: {
   # Use the latest LLVM.
   inherit (pkgs) llvmPackages;
 
-  # Disable GHC 8.6.x core libraries.
-  array = null;
-  base = null;
-  binary = null;
-  bytestring = null;
-  Cabal = null;
-  containers = null;
-  deepseq = null;
-  directory = null;
-  filepath = null;
-  ghc-boot = null;
-  ghc-boot-th = null;
-  ghc-compact = null;
-  ghc-heap = null;
-  ghc-prim = null;
-  ghci = null;
-  haskeline = null;
-  hpc = null;
-  integer-gmp = null;
-  libiserv = null;
-  mtl = null;
-  parsec = null;
-  pretty = null;
-  process = null;
-  rts = null;
-  stm = null;
-  template-haskell = null;
-  terminfo = null;
-  text = null;
-  time = null;
-  transformers = null;
-  unix = null;
-  xhtml = null;
-
   # Use to be a core-library, but no longer is since GHC 8.4.x.
   hoopl = self.hoopl_3_10_2_2;
 
diff --git a/pkgs/development/haskell-modules/configuration-ghc-head.nix b/pkgs/development/haskell-modules/configuration-ghc-head.nix
index 99003102ec58..3ae56dc28aa8 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-head.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-head.nix
@@ -7,36 +7,6 @@ self: super: {
   # Use the latest LLVM.
   inherit (pkgs) llvmPackages;
 
-  # Disable GHC 7.11.x core libraries.
-  array = null;
-  base = null;
-  binary = null;
-  bin-package-db = null;
-  bytestring = null;
-  Cabal = null;
-  containers = null;
-  deepseq = null;
-  directory = null;
-  filepath = null;
-  ghc-boot = null;
-  ghc-boot-th = null;
-  ghc-compact = null;
-  ghc-prim = null;
-  ghci = null;
-  haskeline = null;
-  hoopl = null;
-  hpc = null;
-  integer-gmp = null;
-  pretty = null;
-  process = null;
-  rts = null;
-  template-haskell = null;
-  terminfo = null;
-  time = null;
-  transformers = null;
-  unix = null;
-  xhtml = null;
-
   # jailbreak-cabal can use the native Cabal library.
   jailbreak-cabal = pkgs.haskell.packages.ghc802.jailbreak-cabal;
 
diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
index fb1302f60ea5..0926ca3bcbf1 100644
--- a/pkgs/development/haskell-modules/lib.nix
+++ b/pkgs/development/haskell-modules/lib.nix
@@ -382,4 +382,8 @@ rec {
           allPkgconfigDepends;
       };
 
+  # Convert a haskell package name to a valid output name.
+  # Output names cannot contain dashes because they are mapped to shell variables.
+  toOutputName = builtins.replaceStrings ["-"] ["_"];
+
 }
diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index a54967c4e45e..0dae34baad93 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -37,7 +37,7 @@ self:
 let
   inherit (stdenv) buildPlatform hostPlatform;
 
-  inherit (stdenv.lib) fix' extends makeOverridable;
+  inherit (stdenv.lib) fix' extends genAttrs makeOverridable;
   inherit (haskellLib) overrideCabal getHaskellBuildInputs;
 
   mkDerivationImpl = pkgs.callPackage ./generic-builder.nix {
@@ -106,6 +106,16 @@ let
     inherit packages;
   };
 
+  ghcWithPackages = selectFrom: withPackages (selectFrom self);
+
+  ghcWithHoogle = selectFrom:
+    let
+      packages = selectFrom self;
+      hoogle = callPackage ./hoogle.nix {
+        inherit packages;
+      };
+    in withPackages (packages ++ [ hoogle ]);
+
   haskellSrc2nix = { name, src, sha256 ? null, extraCabal2nixOptions ? "" }:
     let
       sha256Arg = if isNull sha256 then "--sha256=" else ''--sha256="${sha256}"'';
@@ -197,15 +207,8 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
         .callCabal2nix (builtins.baseNameOf root) root {};
       in if returnShellEnv then (modifier drv).env else modifier drv;
 
-    ghcWithPackages = selectFrom: withPackages (selectFrom self);
-
-    ghcWithHoogle = selectFrom:
-      let
-        packages = selectFrom self;
-        hoogle = callPackage ./hoogle.nix {
-          inherit packages;
-        };
-      in withPackages (packages ++ [ hoogle ]);
+    inherit ghcWithPackages;
+    inherit ghcWithHoogle;
 
     # Returns a derivation whose environment contains a GHC with only
     # the dependencies of packages listed in `packages`, not the
@@ -243,7 +246,7 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
             (input: pkgs.lib.all (p: input.outPath != p.outPath) selected)
             (pkgs.lib.concatMap (p: p.haskellBuildInputs) packageInputs);
         systemInputs = pkgs.lib.concatMap (p: p.systemBuildInputs) packageInputs;
-        withPackages = if withHoogle then self.ghcWithHoogle else self.ghcWithPackages;
+        withPackages = if withHoogle then ghcWithHoogle else ghcWithPackages;
         mkDrvArgs = builtins.removeAttrs args ["packages" "withHoogle"];
       in pkgs.stdenv.mkDerivation (mkDrvArgs // {
         name = "ghc-shell-for-packages";
@@ -253,9 +256,9 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
         installPhase = "echo $nativeBuildInputs $buildInputs > $out";
       });
 
+  } // genAttrs (ghc.passthru.bootPackages or []) (name: ghc."${haskellLib.toOutputName name}") // {
     ghc = ghc // {
-      withPackages = self.ghcWithPackages;
-      withHoogle = self.ghcWithHoogle;
+      withPackages = ghcWithPackages;
+      withHoogle = ghcWithHoogle;
     };
-
   }
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index cb8135294b83..81b843de390e 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -42,16 +42,22 @@ in rec {
 
   compiler = {
 
-    ghc7103Binary = callPackage ../development/compilers/ghc/7.10.3-binary.nix { };
-    ghc821Binary = callPackage ../development/compilers/ghc/8.2.1-binary.nix { };
+    ghc7103Binary = callPackage ../development/compilers/ghc/7.10.3-binary.nix {
+      inherit haskellLib;
+    };
+    ghc821Binary = callPackage ../development/compilers/ghc/8.2.1-binary.nix {
+      inherit haskellLib;
+    };
 
     ghc7103 = callPackage ../development/compilers/ghc/7.10.3.nix rec {
+      inherit haskellLib;
       bootPkgs = packages.ghc7103Binary;
       inherit (bootPkgs) hscolour;
       buildLlvmPackages = buildPackages.llvmPackages_35;
       llvmPackages = pkgs.llvmPackages_35;
     };
     ghc802 = callPackage ../development/compilers/ghc/8.0.2.nix rec {
+      inherit haskellLib;
       bootPkgs = packages.ghc7103Binary;
       inherit (bootPkgs) hscolour;
       sphinx = pkgs.python27Packages.sphinx;
@@ -59,6 +65,7 @@ in rec {
       llvmPackages = pkgs.llvmPackages_37;
     };
     ghc822 = callPackage ../development/compilers/ghc/8.2.2.nix rec {
+      inherit haskellLib;
       bootPkgs = packages.ghc821Binary;
       inherit (bootPkgs) hscolour alex happy;
       inherit buildPlatform targetPlatform;
@@ -67,18 +74,21 @@ in rec {
       llvmPackages = pkgs.llvmPackages_39;
     };
     ghc843 = callPackage ../development/compilers/ghc/8.4.3.nix rec {
+      inherit haskellLib;
       bootPkgs = packages.ghc821Binary;
       inherit (bootPkgs) alex happy hscolour;
       buildLlvmPackages = buildPackages.llvmPackages_5;
       llvmPackages = pkgs.llvmPackages_5;
     };
     ghc861 = callPackage ../development/compilers/ghc/8.6.1.nix rec {
+      inherit haskellLib;
       bootPkgs = packages.ghc822;
       inherit (bootPkgs) alex happy hscolour;
       buildLlvmPackages = buildPackages.llvmPackages_5;
       llvmPackages = pkgs.llvmPackages_5;
     };
     ghcHEAD = callPackage ../development/compilers/ghc/head.nix rec {
+      inherit haskellLib;
       bootPkgs = packages.ghc821Binary;
       inherit (bootPkgs) alex happy hscolour;
       buildLlvmPackages = buildPackages.llvmPackages_5;
