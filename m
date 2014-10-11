From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Generalize GHC to haskellCompiler in the Haskell infrastrucutre of Nix.
Date: Sat, 11 Oct 2014 18:02:13 +0000
Message-ID: <4476.patch.6269eae84b87@nixpkgs.nixlore.dev>
In-Reply-To: <4476@nixpkgs.nixlore.dev>
References: <4476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4476/commits/6269eae84b870b2a27fc09c46921d6093127811c
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix     |  2 +-
 pkgs/top-level/haskell-defaults.nix | 12 +++++++++---
 pkgs/top-level/haskell-packages.nix | 25 +++++++++++++------------
 3 files changed, 23 insertions(+), 16 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f4a5f9e3a57..d6b181f2481c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3169,7 +3169,7 @@ let
   ghc = recurseIntoAttrs (lib.mapAttrs' (name: value:
     lib.nameValuePair (builtins.substring (builtins.stringLength "packages_") (builtins.stringLength name) name) value.ghc
   ) (lib.filterAttrs (name: value:
-    builtins.substring 0 (builtins.stringLength "packages_") name == "packages_"
+    builtins.substring 0 (builtins.stringLength "packages_ghc") name == "packages_ghc"
   ) haskell));
 
   haskellPackages = haskellPackages_ghc783;
diff --git a/pkgs/top-level/haskell-defaults.nix b/pkgs/top-level/haskell-defaults.nix
index eb3b3a39d244..8a9623e44b8c 100644
--- a/pkgs/top-level/haskell-defaults.nix
+++ b/pkgs/top-level/haskell-defaults.nix
@@ -145,20 +145,26 @@
 
   # Abstraction for Haskell packages collections
   packagesFun = makeOverridable
-   ({ ghcPath
+   ({ ghcPath ? null
+    , haskellCompiler ? callPackage ghcPath ({ ghc = ghcBinary; } // extraArgs)
     , ghcBinary ? ghc6101Binary
     , prefFun
     , extension ? (self : super : {})
     , profExplicit ? false, profDefault ? false
     , modifyPrio ? lowPrio
     , extraArgs ? {}
+    , cabalPackage ? import ../build-support/cabal/default.nix
+    , haskellCompilerWrapperPackage ? import ../development/compilers/ghc/wrapper.nix
+    , haskellCompilerWithPackagesPackage ? import ../development/compilers/ghc/with-packages.nix
+    , haskellCompilerBinaryName ? "ghc"
     } :
     let haskellPackagesClass = import ./haskell-packages.nix {
-          inherit pkgs newScope modifyPrio;
+          inherit pkgs newScope modifyPrio cabalPackage;
           enableLibraryProfiling =
             if profExplicit then profDefault
                             else config.cabal.libraryProfiling or profDefault;
-          ghc = callPackage ghcPath ({ ghc = ghcBinary; } // extraArgs);
+          inherit haskellCompiler;
+          inherit haskellCompilerWrapperPackage haskellCompilerWithPackagesPackage haskellCompilerBinaryName;
         };
         haskellPackagesPrefsClass = self : let super = haskellPackagesClass self; in super // prefFun self super;
         haskellPackagesExtensionClass = self : let super = haskellPackagesPrefsClass self; in super // extension self super;
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index b3e000651a47..177d700940cc 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -43,11 +43,12 @@
 #
 # For most packages, however, we keep only one version, and use default.nix.
 
-{ pkgs, newScope, ghc, modifyPrio ? (x : x)
+{ pkgs, newScope, haskellCompiler, modifyPrio ? (x : x), cabalPackage
+, haskellCompilerWrapperPackage, haskellCompilerWithPackagesPackage, haskellCompilerBinaryName
 , enableLibraryProfiling ? false
-, enableSharedLibraries ? pkgs.stdenv.lib.versionOlder "7.7" ghc.version
-, enableSharedExecutables ? pkgs.stdenv.lib.versionOlder "7.7" ghc.version
-, enableCheckPhase ? pkgs.stdenv.lib.versionOlder "7.4" ghc.version
+, enableSharedLibraries ? ((haskellCompilerBinaryName == "ghc") && (pkgs.stdenv.lib.versionOlder "7.7" haskellCompiler.version))
+, enableSharedExecutables ? ((haskellCompilerBinaryName == "ghc") && (pkgs.stdenv.lib.versionOlder "7.7" haskellCompiler.version))
+, enableCheckPhase ? ((haskellCompilerBinaryName == "ghc") && (pkgs.stdenv.lib.versionOlder "7.4" haskellCompiler.version))
 , enableStaticLibraries ? true
 }:
 
@@ -70,12 +71,12 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
   # Nix. Because the wrapper is so much more useful than the plain GHC, we
   # call the plain GHC ghcPlain and the wrapped GHC simply ghc.
 
-  ghcPlain = pkgs.lowPrio ghc; # Note that "ghc" is not "self.ghc" and
+  ${haskellCompilerBinaryName + "Plain"} = pkgs.lowPrio haskellCompiler; # Note that "ghc" is not "self.ghc" and
                                # refers to the function argument at the
                                # top of this file.
 
-  ghc = callPackage ../development/compilers/ghc/wrapper.nix {
-    ghc = ghc; # refers to ghcPlain
+  ${haskellCompilerBinaryName} = callPackage haskellCompilerWrapperPackage {
+    ${haskellCompilerBinaryName} = haskellCompiler; # refers to ghcPlain/ghcjsPlain/hastePlain
   };
 
   # An experimental wrapper around ghcPlain that does not automatically
@@ -83,18 +84,18 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
   # in its global database. The set of packages can be specified as an
   # argument to this function.
 
-  ghcWithPackages = pkgs : callPackage ../development/compilers/ghc/with-packages.nix {
-    ghc = ghc;                  # refers to ghcPlain
+  ${haskellCompilerBinaryName + "WithPackages"} = pkgs : callPackage haskellCompilerWithPackagesPackage {
+    ${haskellCompilerBinaryName} = haskellCompiler;  # refers to ghcPlain/ghcjsPlain/hastePlain
     packages = pkgs self;
     ignoreCollisions = false;
   };
 
-  ghcWithPackagesOld = pkgs : (self.ghcWithPackages pkgs).override { ignoreCollisions = true; };
+  ${haskellCompilerBinaryName + "WithPackagesOld"} = pkgs : (self.ghcWithPackages pkgs).override { ignoreCollisions = true; };
 
   # This is the Cabal builder, the function we use to build most Haskell
   # packages. It isn't the Cabal library, which is spelled "Cabal".
 
-  cabal = callPackage ../build-support/cabal {
+  cabal = callPackage cabalPackage {
     Cabal = null;               # prefer the Cabal version shipped with the compiler
     hscolour = self.hscolourBootstrap;
     inherit enableLibraryProfiling enableCheckPhase
@@ -3014,7 +3015,7 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
       extension = self : super : {
         hyperlinkSource = false;
         configureFlags = super.configureFlags or "" +
-          pkgs.lib.optionalString (pkgs.stdenv.lib.versionOlder "6.12" ghc.version) " --ghc-option=-rtsopts";
+          pkgs.lib.optionalString ((haskellCompilerBinaryName == "ghc") && (pkgs.stdenv.lib.versionOlder "6.12" haskellCompiler.version)) " --ghc-option=-rtsopts";
       };
     };
   };
