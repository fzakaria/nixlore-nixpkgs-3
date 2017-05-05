From: "Judah Jacobson" <judah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix use of `isDarwin` conditionals.
Date: Fri, 05 May 2017 16:27:26 +0000
Message-ID: <25537.patch.2caa7b88ae52@nixpkgs.nixlore.dev>
In-Reply-To: <25537@nixpkgs.nixlore.dev>
References: <25537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25537/commits/2caa7b88ae52caccac9c1b07c52af0080e9417c3
X-GitHub-Login: judah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/generic-builder.nix       | 36 +++++++--------
 .../haskell-modules/with-packages-wrapper.nix | 44 +++++++++----------
 2 files changed, 38 insertions(+), 42 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 29f0fc5b496a..65569dfb9ba1 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -228,25 +228,23 @@ stdenv.mkDerivation ({
         configureFlags+=" --extra-lib-dirs=$p/lib"
       fi
     done
-
-    if "${if stdenv.isDarwin then "true" else "false"}"; then
-      # Work around a limit in the Mac OS X Sierra linker on the number of paths
-      # referenced by any one dynamic library:
-      #
-      # Create a local directory with symlinks of the *.dylib (Mac OS X shared
-      # libraries) from all the dependencies.
-      local dynamicLinksDir="$out/lib/links"
-      mkdir -p $dynamicLinksDir
-      local foundDylib=false
-      for d in $(grep dynamic-library-dirs $packageConfDir/*|awk '{print $2}'); do
-        ln -s $d/*.dylib $dynamicLinksDir
-      done
-      # Edit the local package DB to reference the links directory.
-      for f in $packageConfDir/*.conf; do
-        sed -i "s,dynamic-library-dirs: .*,dynamic-library-dirs: $dynamicLinksDir," $f
-      done
-    fi
-
+  '' + (optionalString stdenv.isDarwin ''
+    # Work around a limit in the Mac OS X Sierra linker on the number of paths
+    # referenced by any one dynamic library:
+    #
+    # Create a local directory with symlinks of the *.dylib (Mac OS X shared
+    # libraries) from all the dependencies.
+    local dynamicLinksDir="$out/lib/links"
+    mkdir -p $dynamicLinksDir
+    local foundDylib=false
+    for d in $(grep dynamic-library-dirs $packageConfDir/*|awk '{print $2}'); do
+      ln -s $d/*.dylib $dynamicLinksDir
+    done
+    # Edit the local package DB to reference the links directory.
+    for f in $packageConfDir/*.conf; do
+      sed -i "s,dynamic-library-dirs: .*,dynamic-library-dirs: $dynamicLinksDir," $f
+    done
+  '') + ''
     ${ghcCommand}-pkg --${packageDbFlag}="$packageConfDir" recache
 
     runHook postSetupCompilerEnvironment
diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
index bcbfa32bb1eb..147a021ff534 100644
--- a/pkgs/development/haskell-modules/with-packages-wrapper.nix
+++ b/pkgs/development/haskell-modules/with-packages-wrapper.nix
@@ -96,30 +96,28 @@ symlinkJoin {
         makeWrapper ${ghc}/bin/$prg $out/bin/$prg --add-flags "${packageDBFlag}=${packageCfgDir}"
       fi
     done
-
+  '' + (lib.optionalString stdenv.isDarwin ''
     # Work around a linker limit in Mac OS X Sierra (see generic-builder.nix):
-    if "${if stdenv.isDarwin then "true" else "false"}"; then
-      local packageConfDir="$out/lib/${ghc.name}/package.conf.d";
-      local dynamicLinksDir="$out/lib/links"
-      mkdir -p $dynamicLinksDir
-      # Clean up the old links that may have been (transitively) included by
-      # symlinkJoin:
-      rm -f $dynamicLinksDir/*
-      for d in $(grep dynamic-library-dirs $packageConfDir/*|awk '{print $2}'); do
-        ln -s $d/*.dylib $dynamicLinksDir
-      done
-      for f in $packageConfDir/*.conf; do
-        # Initially, $f is a symlink to a read-only file in one of the inputs
-        # (as a result of this symlinkJoin derivation).
-        # Replace it with a copy whose dynamic-library-dirs points to
-        # $dynamicLinksDir
-        cp $f $f-tmp
-        rm $f
-        sed "s,dynamic-library-dirs: .*,dynamic-library-dirs: $dynamicLinksDir," $f-tmp > $f
-        rm $f-tmp
-      done
-    fi
-
+    local packageConfDir="$out/lib/${ghc.name}/package.conf.d";
+    local dynamicLinksDir="$out/lib/links"
+    mkdir -p $dynamicLinksDir
+    # Clean up the old links that may have been (transitively) included by
+    # symlinkJoin:
+    rm -f $dynamicLinksDir/*
+    for d in $(grep dynamic-library-dirs $packageConfDir/*|awk '{print $2}'); do
+      ln -s $d/*.dylib $dynamicLinksDir
+    done
+    for f in $packageConfDir/*.conf; do
+      # Initially, $f is a symlink to a read-only file in one of the inputs
+      # (as a result of this symlinkJoin derivation).
+      # Replace it with a copy whose dynamic-library-dirs points to
+      # $dynamicLinksDir
+      cp $f $f-tmp
+      rm $f
+      sed "s,dynamic-library-dirs: .*,dynamic-library-dirs: $dynamicLinksDir," $f-tmp > $f
+      rm $f-tmp
+    done
+  '') + ''
     ${lib.optionalString hasLibraries "$out/bin/${ghcCommand}-pkg recache"}
     ${# ghcjs will read the ghc_libdir file when resolving plugins.
       lib.optionalString (isGhcjs && ghcLibdir != null) ''
