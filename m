From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] haskell-ng: check for include/lib in bash, not nix
Date: Wed, 11 Feb 2015 17:53:26 +0000
Message-ID: <6307.patch.cc08154ea591@nixpkgs.nixlore.dev>
In-Reply-To: <6307@nixpkgs.nixlore.dev>
References: <6307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6307/commits/cc08154ea591915c5c47fa88f550055ff6fe6650
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The check if the include/lib directory exists is easier to do in
bash. Doing it in bash also means that we don't have to build the
systemLibraries store paths just to evaluate the derivation (this fixes
the tarball build).
---
 .../haskell-modules/generic-builder.nix       | 23 +++++++++----------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 75fe64a5c0cf..f8b915e9d444 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -79,7 +79,7 @@ let
     (optionalString (versionOlder "7" ghc.version) (enableFeature enableStaticLibraries "library-vanilla"))
     (optionalString (versionOlder "7.4" ghc.version) (enableFeature enableSharedExecutables "executable-dynamic"))
     (optionalString (versionOlder "7" ghc.version) (enableFeature doCheck "tests"))
-  ] ++ extraLibFlags ++ extraIncludeFlags;
+  ];
 
   setupCompileFlags = [
     (optionalString (versionOlder "7.8" ghc.version) "-j$NIX_BUILD_CORES")
@@ -101,15 +101,14 @@ let
   haskellBuildInputsClosure = stdenv.lib.filter isHaskellPkg (stdenv.lib.closePropagation allBuildInputs);
   systemBuildInputs = stdenv.lib.filter isSystemPkg allBuildInputs;
 
-  # Note: cannot use builtins.pathExists here because that doesn't work for strings
-  # with contexts.
-  hasSubPath = path: sub: builtins.readDir path ? ${sub};
-  subPaths = subs: with stdenv.lib;
-    concatMap (path: map (sub: path + "/" + sub) (filter (hasSubPath path) subs));
+  subPaths = subs: stdenv.lib.concatMap (path: map (sub: path + "/" + sub) subs);
   extraIncludeDirs = subPaths ["include"] systemLibraries;
   extraLibDirs = subPaths ["lib" "lib64"] systemLibraries;
-  extraIncludeFlags = map (x: "--extra-include-dirs=" + x) extraIncludeDirs;
-  extraLibFlags = map (x: "--extra-lib-dirs=" + x) extraLibDirs;
+  addConfigureIfExists = flag: path:
+    '' if [ -d ${path} ]; then configureFlags+=" --${flag}=${path}"; fi
+    '';
+  addLibFlags = stdenv.lib.concatMapStrings (addConfigureIfExists "extra-lib-dirs") extraLibDirs;
+  addIncludeFlags = stdenv.lib.concatMapStrings (addConfigureIfExists "extra-include-dirs") extraIncludeDirs;
 
 in
 stdenv.mkDerivation ({
@@ -134,16 +133,16 @@ stdenv.mkDerivation ({
     ghcDir=$(mktemp -d)/ghc
     local realout="$out"
     export out=$ghcDir
-    ${withPackagesBuilder { 
-      paths = haskellBuildInputsClosure; 
-      ignoreCollisions = false; 
+    ${withPackagesBuilder {
+      paths = haskellBuildInputsClosure;
+      ignoreCollisions = false;
     }}
     export out=$realout
 
     export PATH="$ghcDir/bin:$PATH"
     ${optionalString (hasActiveLibrary && hyperlinkSource) "export PATH=${hscolour}/bin:$PATH"}
     setupCompileFlags="${stdenv.lib.concatStringsSep " " setupCompileFlags}"
-    configureFlags="${stdenv.lib.concatStringsSep " " defaultConfigureFlags} $configureFlags"
+    ${addLibFlags}${addIncludeFlags}configureFlags="${stdenv.lib.concatStringsSep " " defaultConfigureFlags} $configureFlags"
 
     runHook postSetupCompilerEnvironment
   '';
