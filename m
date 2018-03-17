From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/44] use custom package database
Date: Sat, 17 Mar 2018 15:41:42 +0000
Message-ID: <37254.patch.9919e6a1bec9@nixpkgs.nixlore.dev>
In-Reply-To: <37254@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254/commits/9919e6a1bec9e34320fd7d55c5b1270d6b9888d8
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adapted from https://github.com/obsidiansystems/nixpkgs/commit/b69f420121120433220c568e4b35ade539ef60f2 by @Ericson2314
---
 .../haskell-modules/generic-builder.nix       | 33 +++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 3ab77c42cbba..7ffa21d60ed1 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -232,7 +232,10 @@ stdenv.mkDerivation ({
 
     packageConfDir="$TMPDIR/package.conf.d"
     mkdir -p $packageConfDir
-
+  '' + (optionalString (isCross && setupHaskellDepends != []) ''
+      setupPackageConfDir="$TMPDIR/setup-package.conf.d"
+      mkdir -p $setupPackageConfDir
+  '') + ''
     setupCompileFlags="${concatStringsSep " " setupCompileFlags}"
     configureFlags="${concatStringsSep " " defaultConfigureFlags} $configureFlags"
 
@@ -268,6 +271,28 @@ stdenv.mkDerivation ({
     for f in "$packageConfDir/"*.conf; do
       sed -i "s,dynamic-library-dirs: .*,dynamic-library-dirs: $dynamicLinksDir," $f
     done
+  '') + (optionalString (isCross && setupHaskellDepends != []) ''
+      # Note: We'll iterate only over pkgsHostTarget, as pkgsHostHost contain
+      #       packages that are not build-host specific.  I (@angerman) see
+      #       for example in pkgsHostHost: libiconv-x86_64-pc-mingw32 and libiconv-osx-10.11.6
+      #       at the same time.
+      #
+      # We build the Setup.hs on the *build* machine, and as such should only add
+      # dependencies for the build machine.
+      #
+      for p in "''${pkgsHostTarget[@]}"; do
+        if [ -d "$p/lib/${nativeGhc.name}/package.conf.d" ]; then
+          cp -f "$p/lib/${nativeGhc.name}/package.conf.d/"*.conf $setupPackageConfDir/
+          continue
+        fi
+        if [ -d "$p/include" ]; then
+          setupConfigureFlags+=" --extra-include-dirs=$p/include"
+        fi
+        if [ -d "$p/lib" ]; then
+          setupConfigureFlags+=" --extra-lib-dirs=$p/lib"
+        fi
+      done
+      ${nativeGhcCommand}-pkg --${packageDbFlag}="$setupPackageConfDir" recache
   '') + ''
     ${ghcCommand}-pkg --${packageDbFlag}="$packageConfDir" recache
 
@@ -282,7 +307,11 @@ stdenv.mkDerivation ({
     done
 
     echo setupCompileFlags: $setupCompileFlags
-    ${nativeGhcCommand} $setupCompileFlags --make -o Setup -odir $TMPDIR -hidir $TMPDIR $i
+    ${optionalString (isCross && setupHaskellDepends != [])
+       ''
+       echo GHC_PACKAGE_PATH="$setupPackageConfDir:"
+       GHC_PACKAGE_PATH="$setupPackageConfDir:" ''
+    }${nativeGhcCommand} $setupCompileFlags --make -o Setup -odir $TMPDIR -hidir $TMPDIR $i
 
     runHook postCompileBuildDriver
   '';
