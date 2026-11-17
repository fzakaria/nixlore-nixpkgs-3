From: "Guillaume Bouchard" <guillaum.bouchard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.ghc1001: init at 10.0.1-rc1
Date: Tue, 17 Nov 2026 14:23:34 +0000
Message-ID: <589534.patch.c4eb52ccc114@nixpkgs.nixlore.dev>
In-Reply-To: <589534@nixpkgs.nixlore.dev>
References: <589534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589534/commits/c4eb52ccc1144f6434543de41f8271a1e1df012d
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Wolfgang Walther <walther@ŧechnowledgy.de>
---
 pkgs/development/compilers/ghc/10.0.1.nix     |  5 ++
 .../configuration-ghc-10.0.x.nix              | 58 +++++++++++++++++++
 .../configuration-ghc-9.16.x.nix              | 57 ------------------
 pkgs/top-level/haskell-packages.nix           | 16 ++++-
 4 files changed, 78 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/development/compilers/ghc/10.0.1.nix
 create mode 100644 pkgs/development/haskell-modules/configuration-ghc-10.0.x.nix
 delete mode 100644 pkgs/development/haskell-modules/configuration-ghc-9.16.x.nix

diff --git a/pkgs/development/compilers/ghc/10.0.1.nix b/pkgs/development/compilers/ghc/10.0.1.nix
new file mode 100644
index 000000000000..6ed85bae8340
--- /dev/null
+++ b/pkgs/development/compilers/ghc/10.0.1.nix
@@ -0,0 +1,5 @@
+import ./common-hadrian.nix {
+  url = "https://downloads.haskell.org/ghc/10.0.1-rc1/ghc-10.0.0.20261210-src.tar.gz";
+  version = "10.0.0.20261210";
+  sha256 = "e4ebda3c9f1adef39a1c9256208bd8c52a8635b4723d737c14ab06dabd9ab6ef";
+}
diff --git a/pkgs/development/haskell-modules/configuration-ghc-10.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-10.0.x.nix
new file mode 100644
index 000000000000..fbf4aa5a78ee
--- /dev/null
+++ b/pkgs/development/haskell-modules/configuration-ghc-10.0.x.nix
@@ -0,0 +1,58 @@
+{ pkgs, haskellLib }:
+
+let
+  inherit (pkgs) lib;
+
+in
+
+self: super: {
+  # Disable GHC core libraries
+  array = null;
+  base = null;
+  binary = null;
+  bytestring = null;
+  Cabal = null;
+  Cabal-syntax = null;
+  containers = null;
+  deepseq = null;
+  directory = null;
+  exceptions = null;
+  file-io = null;
+  filepath = null;
+  ghc-bignum = null;
+  ghc-boot = null;
+  ghc-boot-th = null;
+  ghc-compact = null;
+  ghc-experimental = null;
+  ghc-heap = null;
+  ghc-internal = null;
+  ghc-platform = null;
+  ghc-prim = null;
+  ghc-toolchain = null;
+  ghci = null;
+  haddock-api = null;
+  haddock-library = null;
+  haskeline = null;
+  hpc = null;
+  integer-gmp = null;
+  libffi-clib = null;
+  mtl = null;
+  os-string = null;
+  parsec = null;
+  pretty = null;
+  process = null;
+  rts = null;
+  semaphore-compat = null;
+  stm = null;
+  system-cxx-std-lib = null;
+  template-haskell = null;
+  template-haskell-lift = null;
+  template-haskell-quasiquoter = null;
+  terminfo = null;
+  text = null;
+  time = null;
+  transformers = null;
+  unix = null;
+  xhtml = null;
+  Win32 = null;
+}
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.16.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.16.x.nix
deleted file mode 100644
index 625165fd46a0..000000000000
--- a/pkgs/development/haskell-modules/configuration-ghc-9.16.x.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ pkgs, haskellLib }:
-
-let
-  inherit (pkgs) lib;
-
-in
-
-self: super: {
-  # Disable GHC core libraries
-  array = null;
-  base = null;
-  binary = null;
-  bytestring = null;
-  Cabal = null;
-  Cabal-syntax = null;
-  containers = null;
-  deepseq = null;
-  directory = null;
-  exceptions = null;
-  file-io = null;
-  filepath = null;
-  ghc-bignum = null;
-  ghc-boot = null;
-  ghc-boot-th = null;
-  ghc-compact = null;
-  ghc-experimental = null;
-  ghc-heap = null;
-  ghc-internal = null;
-  ghc-platform = null;
-  ghc-prim = null;
-  ghc-toolchain = null;
-  ghci = null;
-  haddock-api = null;
-  haddock-library = null;
-  haskeline = null;
-  hpc = null;
-  integer-gmp = null;
-  mtl = null;
-  os-string = null;
-  parsec = null;
-  pretty = null;
-  process = null;
-  rts = null;
-  semaphore-compat = null;
-  stm = null;
-  system-cxx-std-lib = null;
-  template-haskell = null;
-  template-haskell-lift = null;
-  template-haskell-quasiquoter = null;
-  terminfo = null;
-  text = null;
-  time = null;
-  transformers = null;
-  unix = null;
-  xhtml = null;
-  Win32 = null;
-}
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 199cfaff6026..60e37b8d1ea5 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -68,6 +68,7 @@ let
     ghc910 = sets.ghc9103;
     ghc912 = sets.ghc9125;
     ghc914 = sets.ghc9142;
+    ghc100 = sets.ghc1001;
 
     microhs_0_16 = sets.microhs_0_16_8_0;
     microhs = sets.microhs_0_16;
@@ -189,6 +190,14 @@ in
         inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
         inherit buildTargetLlvmPackages llvmPackages;
       };
+      ghc1001 = callPackage ../development/compilers/ghc/10.0.1.nix {
+        bootPkgs =
+          # No suitable bindist packaged yet
+          bb.packages.ghc9103;
+        inherit (buildPackages.python3Packages) sphinx;
+        inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
+        inherit buildTargetLlvmPackages llvmPackages;
+      };
       ghcHEAD = callPackage ../development/compilers/ghc/head.nix {
         bootPkgs =
           # No suitable bindist packaged yet
@@ -288,10 +297,15 @@ in
         ghc = bh.compiler.ghc9142;
         compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.14.x.nix { };
       };
+      ghc1001 = callPackage ../development/haskell-modules {
+        buildHaskellPackages = bh.packages.ghc1001;
+        ghc = bh.compiler.ghc1001;
+        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-10.0.x.nix { };
+      };
       ghcHEAD = callPackage ../development/haskell-modules {
         buildHaskellPackages = bh.packages.ghcHEAD;
         ghc = bh.compiler.ghcHEAD;
-        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.16.x.nix { };
+        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-10.0.x.nix { };
       };
 
       native-bignum =
