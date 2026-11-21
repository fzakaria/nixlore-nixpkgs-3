From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] haskell.compiler.ghc9141: drop
Date: Sat, 21 Nov 2026 12:31:50 +0000
Message-ID: <591265.patch.b346ce81294e@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/b346ce81294ed1bc17aaf954fcc10da3912a072b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/9.14.1.nix         |  4 ----
 pkgs/development/compilers/ghc/common-hadrian.nix |  4 ++--
 pkgs/top-level/haskell-packages.nix               | 13 -------------
 pkgs/top-level/release-haskell.nix                |  8 --------
 4 files changed, 2 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/development/compilers/ghc/9.14.1.nix

diff --git a/pkgs/development/compilers/ghc/9.14.1.nix b/pkgs/development/compilers/ghc/9.14.1.nix
deleted file mode 100644
index a31344c891f6..000000000000
--- a/pkgs/development/compilers/ghc/9.14.1.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-import ./common-hadrian.nix {
-  version = "9.14.1";
-  sha256 = "2a83779c9af86554a3289f2787a38d6aa83d00d136aa9f920361dd693c101e77";
-}
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 4fcdf3f1e462..6b41f92fd289 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -318,14 +318,14 @@
       ]
 
       # Fix docs build with Sphinx >= 9 https://gitlab.haskell.org/ghc/ghc/-/issues/26810
-      ++ lib.optionals (lib.versionOlder version "9.12.4" || version == "9.14.1") [
+      ++ lib.optionals (lib.versionOlder version "9.12.4") [
         ./ghc-9.6-or-later-docs-sphinx-9.patch
       ]
 
       # Fixes rts/Types.h missing from the install when targeting javascript
       # See https://gitlab.haskell.org/ghc/ghc/-/merge_requests/15740, krank:ignore-line
       # https://gitlab.haskell.org/ghc/ghc/-/issues/27033. krank:ignore-line
-      ++ lib.optionals (version == "9.12.3" || version == "9.14.1") [
+      ++ lib.optionals (version == "9.12.3") [
         (fetchpatch {
           name = "ghc-9.12.3-ghcjs-install-rts-types.h.patch";
           url = "https://gitlab.haskell.org/ghc/ghc/-/commit/5b1be555be4f0989d78c274991c5046d7ac6d25e.patch";
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 184a1c8de86e..77a2dc59bf2f 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -197,14 +197,6 @@ in
         inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
         inherit buildTargetLlvmPackages llvmPackages;
       };
-      ghc9141 = callPackage ../development/compilers/ghc/9.14.1.nix {
-        bootPkgs =
-          # No suitable bindist packaged yet
-          bb.packages.ghc9103;
-        inherit (buildPackages.python3Packages) sphinx;
-        inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
-        inherit buildTargetLlvmPackages llvmPackages;
-      };
       ghc9142 = callPackage ../development/compilers/ghc/9.14.2.nix {
         bootPkgs =
           # No suitable bindist packaged yet
@@ -317,11 +309,6 @@ in
         ghc = bh.compiler.ghc9125;
         compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.12.x.nix { };
       };
-      ghc9141 = callPackage ../development/haskell-modules {
-        buildHaskellPackages = bh.packages.ghc9141;
-        ghc = bh.compiler.ghc9141;
-        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.14.x.nix { };
-      };
       ghc9142 = callPackage ../development/haskell-modules {
         buildHaskellPackages = bh.packages.ghc9142;
         ghc = bh.compiler.ghc9142;
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index f5caff5d4073..c7df9259d091 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -68,7 +68,6 @@ let
     ghc984
     ghc9103
     ghc9125
-    ghc9141
     ghc9142
   ];
 
@@ -518,17 +517,14 @@ let
       Cabal_3_10_3_0 = lib.subtractLists [
         # time < 1.13 conflicts with time == 1.14.* || == 1.15.*
         compilerNames.ghc9125
-        compilerNames.ghc9141
         compilerNames.ghc9142
       ] released;
       Cabal_3_12_1_0 = lib.subtractLists [
         # time < 1.15 conflicts with time == 1.15.*
-        compilerNames.ghc9141
         compilerNames.ghc9142
       ] released;
       Cabal_3_14_2_0 = lib.subtractLists [
         # time < 1.15 conflicts with time == 1.15.*
-        compilerNames.ghc9141
         compilerNames.ghc9142
       ] released;
       Cabal_3_16_1_0 = released;
@@ -549,7 +545,6 @@ let
         compilerNames.ghc910
       ];
       haskell-debugger = [
-        compilerNames.ghc9141
         compilerNames.ghc9142
       ];
       haskell-language-server = released;
@@ -557,7 +552,6 @@ let
       hlint = lib.subtractLists [
         # https://github.com/ndmitchell/hlint/issues/1672
         # https://github.com/ndmitchell/hlint/pull/1673
-        compilerNames.ghc9141
         compilerNames.ghc9142
       ] released;
       hpack = released;
@@ -574,13 +568,11 @@ let
       ghc-source-gen = released;
       ghc-tags = lib.subtractLists [
         # https://github.com/arybczak/ghc-tags/pull/31
-        compilerNames.ghc9141
         compilerNames.ghc9142
       ] released;
       hashable = released;
       primitive = released;
       scrod = [
-        compilerNames.ghc9141
         compilerNames.ghc9142
       ];
       semaphore-compat = [
