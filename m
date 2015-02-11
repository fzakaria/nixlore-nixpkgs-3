From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] haskell-ng: make GHC find system packages
Date: Wed, 11 Feb 2015 17:53:24 +0000
Message-ID: <6307.patch.d4b99c0f0ceb@nixpkgs.nixlore.dev>
In-Reply-To: <6307@nixpkgs.nixlore.dev>
References: <6307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6307/commits/d4b99c0f0cebf6f1fff945eacaf316a95a028ff5
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC doesn't seem to respect the RPATH (even for dynamic libraries), but
instead records the value of --extra-include-dirs and --extra-lib-dirs
in the package's installedconf. So we need to set those to the correct values.
---
 .../haskell-modules/generic-builder.nix       | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index ec9aaa43ae00..6f01e3632d21 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -79,7 +79,7 @@ let
     (optionalString (versionOlder "7" ghc.version) (enableFeature enableStaticLibraries "library-vanilla"))
     (optionalString (versionOlder "7.4" ghc.version) (enableFeature enableSharedExecutables "executable-dynamic"))
     (optionalString (versionOlder "7" ghc.version) (enableFeature doCheck "tests"))
-  ];
+  ] ++ extraLibFlags ++ extraIncludeFlags;
 
   setupCompileFlags = [
     (optionalString (versionOlder "7.8" ghc.version) "-j$NIX_BUILD_CORES")
@@ -90,16 +90,24 @@ let
   isSystemPkg = x: !isHaskellPkg x;
 
   propagatedBuildInputs = buildDepends;
-  otherBuildInputs = extraLibraries ++
+  systemLibraries = extraLibraries ++
+                    optionals (pkgconfigDepends != []) ([pkgconfig] ++ pkgconfigDepends);
+  otherBuildInputs = systemLibraries ++
                      buildTools ++
-                     optionals (pkgconfigDepends != []) ([pkgconfig] ++ pkgconfigDepends) ++
                      optionals doCheck testDepends;
   allBuildInputs = propagatedBuildInputs ++ otherBuildInputs;
 
   haskellBuildInputs = stdenv.lib.filter isHaskellPkg allBuildInputs;
+  haskellBuildInputsClosure = stdenv.lib.filter isHaskellPkg (stdenv.lib.closePropagation allBuildInputs);
   systemBuildInputs = stdenv.lib.filter isSystemPkg allBuildInputs;
 
-  paths = stdenv.lib.filter isHaskellPkg (stdenv.lib.closePropagation allBuildInputs);
+  pathExists = x: builtins.pathExists (builtins.unsafeDiscardStringContext x);
+  addEach = xs: p: map (x: p + x) xs;
+  subPaths = ps: xs: with stdenv.lib; filter pathExists (concatMap (addEach ps) xs);
+  extraIncludeDirs = subPaths ["/include"] systemLibraries;
+  extraLibDirs = subPaths ["/lib" "/lib64"] systemLibraries;
+  extraIncludeFlags = addEach extraIncludeDirs "--extra-include-dirs=";
+  extraLibFlags = addEach extraLibDirs "--extra-lib-dirs=";
 
 in
 stdenv.mkDerivation ({
@@ -124,7 +132,10 @@ stdenv.mkDerivation ({
     ghcDir=$(mktemp -d)/ghc
     local realout="$out"
     export out=$ghcDir
-    ${withPackagesBuilder { inherit paths; ignoreCollisions = false; }}
+    ${withPackagesBuilder { 
+      paths = haskellBuildInputsClosure; 
+      ignoreCollisions = false; 
+    }}
     export out=$realout
 
     export PATH="$ghcDir/bin:$PATH"
