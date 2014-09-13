From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] Further work on GHC wrapping.
Date: Sat, 13 Sep 2014 16:01:54 +0000
Message-ID: <4065.patch.0d737a7d67b9@nixpkgs.nixlore.dev>
In-Reply-To: <4065@nixpkgs.nixlore.dev>
References: <4065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4065/commits/0d737a7d67b95189072cf5bd37bb37f9f46bd862
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mainly fixes issues from the first commit.
So far, only GHC 7.8.3 is fixed! Other versions need to be patched
first.

A major change is the introduction of a patch for GHC. The patch makes
GHC evaluate a NIX specific environment variable. The environment
variable is used to hide NIX specific configurations. The idea is to
integrate GHC in NIX without passing NIX specific parameters to GHC.
That reduces the risk of interference between the NIX specific
parameters and e.g. parameters set by a tool.

ghcWithPackages now comes with a script to configure a shell environ-
ment. The script will be installed in /etc/profile.d/ghc-env.sh, and is
sourced automatically by some shell environments.
---
 pkgs/build-support/cabal/default.nix          | 33 +++++++-------
 .../compilers/ghc/7.8.3-nixEnvVar.patch       | 32 +++++++++++++
 pkgs/development/compilers/ghc/7.8.3.nix      |  2 +
 .../compilers/ghc/with-packages.nix           | 45 +++++++++----------
 pkgs/development/compilers/ghc/wrapper.nix    | 36 ++++++++-------
 .../tools/haskell/hdevtools/default.nix       |  3 +-
 6 files changed, 94 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/development/compilers/ghc/7.8.3-nixEnvVar.patch

diff --git a/pkgs/build-support/cabal/default.nix b/pkgs/build-support/cabal/default.nix
index ce8beec367f5..a2f103f6d903 100644
--- a/pkgs/build-support/cabal/default.nix
+++ b/pkgs/build-support/cabal/default.nix
@@ -74,13 +74,13 @@ assert !enableStaticLibraries -> versionOlder "7.7" ghc.version;
             # fname.
             name = if self.isLibrary then
                      if enableLibraryProfiling && self.enableSharedLibraries then
-                       "haskell-${self.pname}-ghc${ghc.ghc.version}-${self.version}-profiling-shared"
+                       "haskell-${self.pname}-ghc${ghc.ghcPlain.version}-${self.version}-profiling-shared"
                      else if enableLibraryProfiling && !self.enableSharedLibraries then
-                       "haskell-${self.pname}-ghc${ghc.ghc.version}-${self.version}-profiling"
+                       "haskell-${self.pname}-ghc${ghc.ghcPlain.version}-${self.version}-profiling"
                      else if !enableLibraryProfiling && self.enableSharedLibraries then
-                       "haskell-${self.pname}-ghc${ghc.ghc.version}-${self.version}-shared"
+                       "haskell-${self.pname}-ghc${ghc.ghcPlain.version}-${self.version}-shared"
                      else
-                       "haskell-${self.pname}-ghc${ghc.ghc.version}-${self.version}"
+                       "haskell-${self.pname}-ghc${ghc.ghcPlain.version}-${self.version}"
                    else
                      "${self.pname}-${self.version}";
 
@@ -185,6 +185,9 @@ assert !enableStaticLibraries -> versionOlder "7.7" ghc.version;
             configurePhase = ''
               eval "$preConfigure"
 
+              # Trigger the creation of an unique package-db for the current build
+              export NIX_GHC_PKG_DIR_OVERRIDE="$(mktemp -d --dry-run --tmpdir=$TMPDIR)"
+
               ${optionalString self.jailbreak "${jailbreakCabal}/bin/jailbreak-cabal ${self.pname}.cabal"}
 
               for i in Setup.hs Setup.lhs ${defaultSetupHs}; do
@@ -193,7 +196,7 @@ assert !enableStaticLibraries -> versionOlder "7.7" ghc.version;
               ghc --make -o Setup -odir $TMPDIR $i
 
               for p in $extraBuildInputs $propagatedNativeBuildInputs; do
-                if [ -d "$p/lib/ghc-${ghc.ghc.version}/package.conf.d" ]; then
+                if [ -d "$p/lib/ghc-${ghc.ghcPlain.version}/package.conf.d" ]; then
                   # Haskell packages don't need any extra configuration.
                   continue;
                 fi
@@ -208,7 +211,7 @@ assert !enableStaticLibraries -> versionOlder "7.7" ghc.version;
               done
 
               ${optionalString (self.enableSharedExecutables && self.stdenv.isLinux) ''
-                configureFlags+=" --ghc-option=-optl=-Wl,-rpath=$out/lib/${ghc.ghc.name}/${self.pname}-${self.version}"
+                configureFlags+=" --ghc-option=-optl=-Wl,-rpath=$out/lib/${ghc.ghcPlain.name}/${self.pname}-${self.version}"
               ''}
               ${optionalString (self.enableSharedExecutables && self.stdenv.isDarwin) ''
                 configureFlags+=" --ghc-option=-optl=-Wl,-headerpad_max_install_names"
@@ -237,8 +240,7 @@ assert !enableStaticLibraries -> versionOlder "7.7" ghc.version;
 
               ./Setup build ${self.buildTarget}
 
-              export GHC_PACKAGE_PATH=$(${ghc.GHCPackages})
-              test -n "$noHaddock" || ./Setup haddock --html --hoogle \
+              test -n "$noHaddock" || GHC_PACKAGE_PATH="$NIX_GHC_PKG_DIR_OVERRIDE": ./Setup haddock --html --hoogle \
                   ${optionalString self.hyperlinkSource "--hyperlink-source"}
 
               eval "$postBuild"
@@ -262,11 +264,12 @@ assert !enableStaticLibraries -> versionOlder "7.7" ghc.version;
 
               mkdir -p $out/bin # necessary to get it added to PATH
 
-              local confDir=$out/lib/ghc-${ghc.ghc.version}/package.conf.d
-              local installedPkgConf=$confDir/${self.fname}.installedconf
+              local confDir=$out/lib/ghc-${ghc.ghcPlain.version}/package.conf.d
+              local installedPkgConf=$confDir/${self.fname}.installedconf #TODO: remove, only kept for compatibility
               local pkgConf=$confDir/${self.fname}.conf
               mkdir -p $confDir
               ./Setup register --gen-pkg-config=$pkgConf
+              #TODO: remove the if case, only kept for compatibility
               if test -f $pkgConf; then
                 echo '[]' > $installedPkgConf
                 GHC_PACKAGE_PATH=$installedPkgConf ghc-pkg --global register $pkgConf --force
@@ -279,16 +282,16 @@ assert !enableStaticLibraries -> versionOlder "7.7" ghc.version;
               ${optionalString (self.enableSharedExecutables && self.isExecutable && self.stdenv.isDarwin) ''
                 for exe in "$out/bin/"* ; do
                   install_name_tool -add_rpath \
-                    $out/lib/${ghc.ghc.name}/${self.pname}-${self.version} $exe
+                    $out/lib/${ghc.ghcPlain.name}/${self.pname}-${self.version} $exe
                 done
               ''}
 
               ${optionalString self.wrapExecutables ''
                 if [ -d "$out/bin" ]; then
-                  mv $out/bin $out/libexec
-                  for exe in `ls $out/libexec`; do
-                      cp ${ghc.ghc}/nix-build-helpers/haskell/mkGHCWrapperContent.txt $out/bin/$exe
-                      sed -i 's@__NIX_GHC_HASKELL_WRAPPER_TARGET__@'$out/libexec/$exe'@' $out/bin/$exe
+                  for exe in `ls $out/bin`; do
+                      mv $out/bin/$exe $out/bin/.$exe-wrapped
+                      cp ${ghc}/nix-build-helpers/haskell/mkGHCWrapperContent.txt $out/bin/$exe
+                      sed -i 's@__NIX_GHC_HASKELL_WRAPPER_TARGET__@'$out/bin/.$exe-wrapped'@' $out/bin/$exe
                       chmod +x $out/bin/$exe
                   done
                 fi
diff --git a/pkgs/development/compilers/ghc/7.8.3-nixEnvVar.patch b/pkgs/development/compilers/ghc/7.8.3-nixEnvVar.patch
new file mode 100644
index 000000000000..d89769fcd01e
--- /dev/null
+++ b/pkgs/development/compilers/ghc/7.8.3-nixEnvVar.patch
@@ -0,0 +1,32 @@
+diff -uprN a/compiler/main/Packages.lhs b/compiler/main/Packages.lhs
+--- a/compiler/main/Packages.lhs
++++ b/compiler/main/Packages.lhs
+@@ -207,7 +207,12 @@ readPackageConfigs dflags = do
+   liftM concat $ mapM (readPackageConfig dflags) confs
+ 
+ resolvePackageConfig :: DynFlags -> PkgConfRef -> IO (Maybe FilePath)
+-resolvePackageConfig dflags GlobalPkgConf = return $ Just (systemPackageConfig dflags)
++resolvePackageConfig dflags GlobalPkgConf = do
++  e_nix_pkg_path <- tryIO (getEnv "NIX_GHC_PACKAGE_PATH")
++  let nix_pkg_path = case e_nix_pkg_path of
++        Left _ -> Just (systemPackageConfig dflags)
++        Right path -> Just path
++  return nix_pkg_path
+ resolvePackageConfig _ UserPkgConf = handleIO (\_ -> return Nothing) $ do
+   appdir <- getAppUserDataDirectory "ghc"
+   let dir = appdir </> (TARGET_ARCH ++ '-':TARGET_OS ++ '-':cProjectVersion)
+diff -uprN a/utils/ghc-pkg/ghc-pkg.wrapper b/utils/ghc-pkg/ghc-pkg.wrapper
+--- a/utils/ghc-pkg/ghc-pkg.wrapper
++++ b/utils/ghc-pkg/ghc-pkg.wrapper
+@@ -1,5 +1,10 @@
+ #!/bin/sh
+ 
+-PKGCONF="$topdir/package.conf.d"
++if [ -z $NIX_GHC_PACKAGE_PATH ]; then
++  PKGCONF="$topdir/package.conf.d"
++else
++  PKGCONF="$NIX_GHC_PACKAGE_PATH"
++fi
++
+ exec "$executablename" --global-package-db "$PKGCONF" ${1+"$@"}
+ 
diff --git a/pkgs/development/compilers/ghc/7.8.3.nix b/pkgs/development/compilers/ghc/7.8.3.nix
index dbcba36fa8ff..2be8414cb28c 100644
--- a/pkgs/development/compilers/ghc/7.8.3.nix
+++ b/pkgs/development/compilers/ghc/7.8.3.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ghc perl gmp ncurses ];
 
+  patches = [ ./7.8.3-nixEnvVar.patch ];
+
   enableParallelBuilding = true;
 
   buildMK = ''
diff --git a/pkgs/development/compilers/ghc/with-packages.nix b/pkgs/development/compilers/ghc/with-packages.nix
index 753a293fef86..3795af65e6d9 100644
--- a/pkgs/development/compilers/ghc/with-packages.nix
+++ b/pkgs/development/compilers/ghc/with-packages.nix
@@ -24,10 +24,12 @@ assert stdenv.lib.versionOlder "6.12" ghc.version;
 # A good way to import the environment set by the wrapper below into
 # your shell is to add the following snippet to your ~/.bashrc:
 #
-#   if [ -e ~/.nix-profile/bin/nix-ghc-env-set ]; then
-#     source ~/.nix-profile/bin/nix-ghc-env-set
+#   if [ -e /etc/profile.d/ghc-env.sh ]; then
+#     source /etc/profile.d/ghc-env.sh
 #   fi
 #
+# Some shell environments pick up the script automatically, though.
+# 
 # You can also directly execute a command within the environment of the
 # wrapper by:
 #
@@ -59,6 +61,7 @@ let
     ${prefix}"NIX_GHCPKG"${splitter}"$out/bin/ghc-pkg"${postfix}
     ${prefix}"NIX_GHC_DOCDIR"${splitter}"${docDir}"${postfix}
     ${prefix}"NIX_GHC_LIBDIR"${splitter}"${libDir}"${postfix}
+    ${prefix}"NIX_GHC_PACKAGE_PATH"${splitter}"${packageCfgDir}"${postfix}
     '' + (if !mkHscope then "" else ''
     ${prefix}"NIX_HASKELL_HSCOPE"${splitter}"$out/nix-build-helpers/haskell/hscope.db"${postfix}
     '') + (if !mkHtags then "" else ''
@@ -91,14 +94,15 @@ buildEnv {
     #
     # all binaries will be wrapped; make space in $out/bin for the wrappers
     #
+    TEMP_BIN_DIR=$(mktemp -d --dry-run --tmpdir=$TMPDIR)
     if [[ -L "$out/bin" && -d "$out/bin" ]]; then
-      mkdir $out/_tmp_bin
+      mkdir $TEMP_BIN_DIR
       for i in `ls $out/bin`; do
-        ln -s $(readlink $out/bin)/$i $out/_tmp_bin/$i
+        ln -s $(readlink $out/bin)/$i $TEMP_BIN_DIR
       done
       rm -f $out/bin
     else
-      mv $out/bin $out/_tmp_bin
+      mv $out/bin $TEMP_BIN_DIR
     fi
     mkdir -p $out/bin
 
@@ -106,7 +110,7 @@ buildEnv {
     #
     # generate helper functions for using the wrapped GHC
     #
-    '' + (writeTextFile "$out/bin/nix-ghc-env-set" (wrapperArguments "export " "=" "") false) + ''
+    '' + (writeTextFile "$out/etc/profile.d/ghc-env.sh" (wrapperArguments "export " "=" "") false) + ''
     '' + (writeTextFile "$out/bin/nix-ghc-env-exec" (''
                                                      #! $SHELL -e
                                                      '' + (wrapperArguments "export " "=" "") + ''
@@ -125,36 +129,29 @@ buildEnv {
     # special treatment for binaries in GHC package
     #
     for prg in ghc ghci ghc-${ghc.version} ghci-${ghc.version}; do
-      if [ -e $out/_tmp_bin/$prg ]; then
-        rm $out/_tmp_bin/$prg
-        $out/nix-build-helpers/nix-ghc-env-wrapper ${ghc}/bin/$prg $out/bin/$prg \
-          --add-flags '"-B$NIX_GHC_LIBDIR"'
-      if
+      rm "$TEMP_BIN_DIR/$prg"
+      $out/nix-build-helpers/nix-ghc-env-wrapper "${ghc}/bin/$prg" "$out/bin/$prg" \
+        --add-flags "-B$out/lib/ghc-${ghc.version}"
     done
 
     for prg in runghc runhaskell; do
-      if [ -e $out/_tmp_bin/$prg ]; then
-        rm $out/_tmp_bin/$prg
-        $out/nix-build-helpers/nix-ghc-env-wrapper ${ghc}/bin/$prg $out/bin/$prg \
-          --add-flags "-f $out/bin/ghc"
-      fi
+      rm "$TEMP_BIN_DIR/$prg"
+      $out/nix-build-helpers/nix-ghc-env-wrapper ${ghc}/bin/$prg $out/bin/$prg \
+        --add-flags "-f $out/bin/ghc"
     done
 
     for prg in ghc-pkg ghc-pkg-${ghc.version}; do
-      if [ -e $out/_tmp_bin/$prg ]; then
-        rm $out/_tmp_bin/$prg
-        $out/nix-build-helpers/nix-ghc-env-wrapper ${ghc}/bin/$prg $out/bin/$prg \
-          --add-flags "${packageDBFlag}=${packageCfgDir}"
-      fi
+      rm "$TEMP_BIN_DIR/$prg"
+      $out/nix-build-helpers/nix-ghc-env-wrapper ${ghc}/bin/$prg $out/bin/$prg
     done
 
 
     #
     # wrap all binaries provided by the library packages, that is all packages except GHC
     #
-    for prg in `ls $out/_tmp_bin`; do
-      TARGET=$(readlink -f $out/_tmp_bin/$prg)
-      rm -f $out/_tmp_bin/$prg
+    for prg in `ls "$TEMP_BIN_DIR"`; do
+      TARGET=$(readlink -f "$TEMP_BIN_DIR/$prg")
+      rm "$TEMP_BIN_DIR/$prg"
       $out/nix-build-helpers/nix-ghc-env-wrapper $TARGET $out/bin/$prg
     done
 
diff --git a/pkgs/development/compilers/ghc/wrapper.nix b/pkgs/development/compilers/ghc/wrapper.nix
index e7c88c3ecb4c..68f22763221a 100644
--- a/pkgs/development/compilers/ghc/wrapper.nix
+++ b/pkgs/development/compilers/ghc/wrapper.nix
@@ -12,8 +12,6 @@ let
   # generate a GHC_PKG database that is passed on with the wrapper.
   # For efficiency reasons, the GHC_PKG database is saved under /tmp/nix-haskell-env...
   #
-  # TODO: Make script portable to systems that don't have a temporary dir under '/tmp'!
-  #
   mkGHCWrapper =
     ghcWrapper:
     target: # content of the file
@@ -32,13 +30,17 @@ let
       if [ ! -z "\$NIX_HASKELL_ENVIRONMENT" ]; then
         exec ${target} "\$@"
       else
-        CACHEDIR=$CACHEDIR_PREFIX
-        for i in \$NIX_PROFILES; do
-          PROFILE=\$(${coreutils}/bin/readlink -f \$i)  #get store path of profile
-          bn="${"\\\${PROFILE##*/}"}"                   #get last dir of store path
-          hash="${"\\\${bn%%-*}"}"                      #get hash of store path
-          CACHEDIR="\$CACHEDIR\$hash"
-        done
+        if [ ! -z "\$NIX_GHC_PKG_DIR_OVERRIDE" ]; then
+          CACHEDIR=\$NIX_GHC_PKG_DIR_OVERRIDE
+        else
+          CACHEDIR=$CACHEDIR_PREFIX
+          for i in \$NIX_PROFILES; do
+            PROFILE=\$(${coreutils}/bin/readlink -f \$i)  #get store path of profile
+            bn="${"\\\${PROFILE##*/}"}"                   #get last dir of store path
+            hash="${"\\\${bn%%-*}"}"                      #get hash of store path
+            CACHEDIR="\$CACHEDIR\$hash"
+          done
+        fi
         if [ ! -d "\$CACHEDIR" ]; then
           ${ghcPlain}/bin/ghc-pkg init \$CACHEDIR
           ARGS=""
@@ -47,7 +49,7 @@ let
           for p in \$PATH; do
             PkgDir="\$p/../lib/ghc-${ghcPlain.version}/package.conf.d"
             for i in "\$PkgDir/"*.conf; do
-              test -f \$i && ln -sf \$i \$CACHEDIR/.
+              test -f \$i && ln -sf \$i \$CACHEDIR
             done
           done
           test -f "${ghcPlain}/lib/ghc-${ghcPlain.version}/package.conf" && \\
@@ -59,6 +61,7 @@ let
         export NIX_GHCPKG=${ghcWrapper}/bin/ghc-pkg
         export NIX_GHC_LIBDIR=${ghcWrapper}/lib/ghc-${ghcPlain.version}
         export NIX_GHC_DOCDIR=${ghcWrapper}/share/doc/ghc/html
+        export NIX_GHC_PACKAGE_PATH=\$CACHEDIR
         exec ${target} ${extraArg} "\$@"
       fi
       EOF_NIX_HASKELL_CONFIGURATION
@@ -67,8 +70,9 @@ let
       '';
 
   #
-  # function needed in cabal.mkDerivation;
-  # will be modified in the future, eventually
+  # The function is kept for compatibility only.
+  # It is not used in NIX though!
+  # It will be removed in the future, eventually.
   #
   GHCPackages =
     let
@@ -108,7 +112,8 @@ let
 in
 let
   ghc761OrLater = !stdenv.lib.versionOlder ghcPlain.version "7.6.1";
-  globalPackageDBFlag = if ghc761OrLater then "--global-package-db" else "--global-conf";
+  packageDBFlag = if ghc761OrLater then "-package-db" else "-package-conf";
+  globalPackageDBFlag = if ghc761OrLater then "-global-package-db" else "-global-conf";
 in
 stdenv.mkDerivation {
   name = "ghc-${ghcPlain.version}-wrapper";
@@ -125,14 +130,13 @@ stdenv.mkDerivation {
     mkdir -p $out/bin
     ls -l
     for prg in ghc ghci ghc-${ghcPlain.version} ghci-${ghcPlain.version}; do
-    '' + (mkGHCWrapper "$out" "${ghcPlain}/bin/$prg" "$out/bin/$prg"
-           "-B$out/lib/ghc-${ghcPlain.version}" true) + ''
+    '' + (mkGHCWrapper "$out" "${ghcPlain}/bin/$prg" "$out/bin/$prg" "-B$out/lib/ghc-${ghcPlain.version}" true) + ''
     done
     for prg in runghc runhaskell; do
     '' + (mkGHCWrapper "$out" "${ghcPlain}/bin/$prg" "$out/bin/$prg" "-f $out/bin/ghc" true) + ''
     done
     for prg in ghc-pkg ghc-pkg-${ghcPlain.version}; do
-    '' + (mkGHCWrapper "$out" "${ghcPlain}/bin/$prg" "$out/bin/$prg" "${globalPackageDBFlag}=\\$CACHEDIR" true) + ''
+    '' + (mkGHCWrapper "$out" "${ghcPlain}/bin/$prg" "$out/bin/$prg" "" true) + ''
     done
     for prg in hp2ps hpc hasktags hsc2hs; do
       test -x ${ghcPlain}/bin/$prg && ln -s ${ghcPlain}/bin/$prg $out/bin/$prg
diff --git a/pkgs/development/tools/haskell/hdevtools/default.nix b/pkgs/development/tools/haskell/hdevtools/default.nix
index a0ac512f0f24..b6d27c6b503c 100644
--- a/pkgs/development/tools/haskell/hdevtools/default.nix
+++ b/pkgs/development/tools/haskell/hdevtools/default.nix
@@ -6,8 +6,7 @@ cabal.mkDerivation (self: {
   sha256 = "1a218m817q35f52fv6mn28sfv136i6fm2mzgdidpm24pc0585gl7";
   isLibrary = false;
   isExecutable = true;
-  wrapExecutable = true;
-  #patches = [ (fetchurl { url = "https://github.com/ts468/hdevtools/pull/2.diff"; md5 = "a974995a85bf03fe1b156d8ab76108bf"; }) ];
+  wrapExecutables = true;
   patches = [ ./github-schell.diff ];
   buildDepends = [ cmdargs ghcPaths network syb time ];
   meta = {
