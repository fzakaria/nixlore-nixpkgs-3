From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] haskell: Add `extraSetupCOmpilerFlags` hook
Date: Wed, 17 Feb 2016 16:19:59 +0000
Message-ID: <13074.patch.b750cd6e3df1@nixpkgs.nixlore.dev>
In-Reply-To: <13074@nixpkgs.nixlore.dev>
References: <13074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13074/commits/b750cd6e3df110f2b3e7d183279a4d1b05e25107
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 451d560ba98d..4b1fd984b981 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -46,6 +46,7 @@
 , preFixup ? "", postFixup ? ""
 , shellHook ? ""
 , coreSetup ? ghc.isCross or false # Use only core packages to build Setup.hs. True for cross-compilers.
+, extraSetupCompileFlags ? []
 , useCpphs ? false
 } @ args:
 
@@ -59,7 +60,7 @@ let
 
   isCross = ghc.isCross or false;
   isGhcjs = ghc.isGhcjs or false;
-  packageDbFlag = if isGhcjs || versionOlder "7.6" ghc.version
+  packageDbFlag = if versionOlder "7.6" ghc.version
                   then "package-db"
                   else "package-conf";
 
@@ -110,9 +111,9 @@ let
 
   setupCompileFlags = [
     (optionalString (!coreSetup) "-${nativePackageDbFlag}=$packageConfDir")
-    (optionalString (isGhcjs || versionOlder "7.8" nativeGhc.version) "-j$NIX_BUILD_CORES")
+    (optionalString (versionOlder "7.8" nativeGhc.version) "-j$NIX_BUILD_CORES")
     (optionalString (versionOlder "7.10" nativeGhc.version) "-threaded") # https://github.com/haskell/cabal/issues/2398
-  ];
+  ] ++ extraSetupCompileFlags;
 
   isHaskellPkg = x: (x ? pname) && (x ? version) && (x ? env);
   isSystemPkg = x: !isHaskellPkg x;
