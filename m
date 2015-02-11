From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] haskell-ng unify shell and build environments
Date: Wed, 11 Feb 2015 17:53:23 +0000
Message-ID: <6307.patch.0b64270b7182@nixpkgs.nixlore.dev>
In-Reply-To: <6307@nixpkgs.nixlore.dev>
References: <6307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6307/commits/0b64270b7182813305552b6b1dd3166c7d6d30ca
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/default.nix  | 13 ++-
 .../haskell-modules/generic-builder.nix       | 90 +++++--------------
 .../haskell-modules/with-packages-builder.nix | 57 ++++++++++++
 .../haskell-modules/with-packages-wrapper.nix | 64 ++-----------
 4 files changed, 96 insertions(+), 128 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/with-packages-builder.nix

diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
index 973ff83c42df..83b896a445a5 100644
--- a/pkgs/development/haskell-modules/default.nix
+++ b/pkgs/development/haskell-modules/default.nix
@@ -15,8 +15,13 @@ let
   haskellPackages = self:
     let
 
+      withPackagesBuilder = pkgs.callPackage ./with-packages-builder.nix {
+        inherit (self) ghc;
+        inherit (pkgs) makeWrapper perl;
+      };
+
       mkDerivation = pkgs.callPackage ./generic-builder.nix {
-        inherit stdenv;
+        inherit stdenv withPackagesBuilder;
         inherit (pkgs) fetchurl pkgconfig glibcLocales coreutils gnugrep gnused;
         inherit (self) ghc jailbreak-cabal;
         hscolour = overrideCabal self.hscolour (drv: {
@@ -54,7 +59,11 @@ let
 
         inherit mkDerivation callPackage;
 
-        ghcWithPackages = pkgs: callPackage ./with-packages-wrapper.nix { packages = pkgs self; };
+        ghcWithPackages = pkgs: callPackage ./with-packages-wrapper.nix {
+          packages = pkgs self;
+          inherit withPackagesBuilder;
+          inherit (ghc) version meta;
+        };
 
         ghc = ghc // { withPackages = self.ghcWithPackages; };
 
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 303a9d7859a9..ec9aaa43ae00 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, ghc, pkgconfig, glibcLocales, coreutils, gnugrep, gnused
-, jailbreak-cabal, hscolour, cpphs
+, jailbreak-cabal, hscolour, cpphs, withPackagesBuilder
 }:
 
 { pname
@@ -62,9 +62,6 @@ let
                      main = defaultMain
                    '';
 
-  ghc76xOrLater = stdenv.lib.versionOlder "7.6" ghc.version;
-  packageDbFlag = if ghc76xOrLater then "package-db" else "package-conf";
-
   hasActiveLibrary = isLibrary && (enableStaticLibraries || enableSharedLibraries || enableLibraryProfiling);
 
   enableParallelBuilding = versionOlder "7.8" ghc.version && !hasActiveLibrary;
@@ -72,11 +69,10 @@ let
   defaultConfigureFlags = [
     "--verbose" "--prefix=$out" "--libdir=\\$prefix/lib/\\$compiler" "--libsubdir=\\$pkgid"
     "--with-gcc=$CC"            # Clang won't work without that extra information.
-    "--package-db=$packageConfDir"
     (optionalString (enableSharedExecutables && stdenv.isLinux) "--ghc-option=-optl=-Wl,-rpath=$out/lib/${ghc.name}/${pname}-${version}")
     (optionalString (enableSharedExecutables && stdenv.isDarwin) "--ghc-option=-optl=-Wl,-headerpad_max_install_names")
     (optionalString enableParallelBuilding "--ghc-option=-j$NIX_BUILD_CORES")
-    (optionalString (useCpphs) "--with-cpphs=${cpphs}/bin/cpphs --ghc-options=-cpp --ghc-options=-pgmP${cpphs}/bin/cpphs --ghc-options=-optP--cpp")
+    (optionalString useCpphs "--with-cpphs=${cpphs}/bin/cpphs --ghc-options=-cpp --ghc-options=-pgmP${cpphs}/bin/cpphs --ghc-options=-optP--cpp")
     (enableFeature enableSplitObjs "split-objs")
     (enableFeature enableLibraryProfiling "library-profiling")
     (enableFeature enableSharedLibraries "shared")
@@ -86,11 +82,11 @@ let
   ];
 
   setupCompileFlags = [
-    (optionalString (!coreSetup) "-${packageDbFlag}=$packageConfDir")
     (optionalString (versionOlder "7.8" ghc.version) "-j$NIX_BUILD_CORES")
   ];
+  setupCompiler = if coreSetup then "${ghc}/bin/ghc" else "ghc";
 
-  isHaskellPkg = x: (x ? pname) && (x ? version) && (x ? env);
+  isHaskellPkg = x: (x ? pname) && (x ? version);
   isSystemPkg = x: !isHaskellPkg x;
 
   propagatedBuildInputs = buildDepends;
@@ -103,7 +99,7 @@ let
   haskellBuildInputs = stdenv.lib.filter isHaskellPkg allBuildInputs;
   systemBuildInputs = stdenv.lib.filter isSystemPkg allBuildInputs;
 
-  ghcEnv = ghc.withPackages (p: haskellBuildInputs);
+  paths = stdenv.lib.filter isHaskellPkg (stdenv.lib.closePropagation allBuildInputs);
 
 in
 stdenv.mkDerivation ({
@@ -125,34 +121,16 @@ stdenv.mkDerivation ({
     runHook preSetupCompilerEnvironment
 
     echo "Building with ${ghc}."
-    export PATH="${ghc}/bin:$PATH"
-    ${optionalString (hasActiveLibrary && hyperlinkSource) "export PATH=${hscolour}/bin:$PATH"}
-
-    packageConfDir="$TMP/package.conf.d"
-    mkdir -p $packageConfDir
-
-    setupCompileFlags="${concatStringsSep " " setupCompileFlags}"
-    configureFlags="${concatStringsSep " " defaultConfigureFlags} $configureFlags"
+    ghcDir=$(mktemp -d)/ghc
+    local realout="$out"
+    export out=$ghcDir
+    ${withPackagesBuilder { inherit paths; ignoreCollisions = false; }}
+    export out=$realout
 
-    local inputClosure=""
-    for i in $propagatedNativeBuildInputs $nativeBuildInputs; do
-      findInputs $i inputClosure propagated-native-build-inputs
-    done
-    for p in $inputClosure; do
-      if [ -d "$p/lib/${ghc.name}/package.conf.d" ]; then
-        cp -f "$p/lib/${ghc.name}/package.conf.d/"*.conf $packageConfDir/
-        continue
-      fi
-      if [ -d "$p/include" ]; then
-        configureFlags+=" --extra-include-dirs=$p/include"
-      fi
-      for d in lib{,64}; do
-        if [ -d "$p/$d" ]; then
-          configureFlags+=" --extra-lib-dirs=$p/$d"
-        fi
-      done
-    done
-    ghc-pkg --${packageDbFlag}="$packageConfDir" recache
+    export PATH="$ghcDir/bin:$PATH"
+    ${optionalString (hasActiveLibrary && hyperlinkSource) "export PATH=${hscolour}/bin:$PATH"}
+    setupCompileFlags="${stdenv.lib.concatStringsSep " " setupCompileFlags}"
+    configureFlags="${stdenv.lib.concatStringsSep " " defaultConfigureFlags} $configureFlags"
 
     runHook postSetupCompilerEnvironment
   '';
@@ -163,7 +141,8 @@ stdenv.mkDerivation ({
     ${optionalString (editedCabalFile != null) ''
       echo "Replacing Cabal file with edited version ${newCabalFile}."
       cp ${newCabalFile} ${pname}.cabal
-    ''}${optionalString jailbreak ''
+    ''}
+    ${optionalString jailbreak ''
       echo "Running jailbreak-cabal to lift version restrictions on build inputs."
       ${jailbreak-cabal}/bin/jailbreak-cabal ${pname}.cabal
     ''}
@@ -179,7 +158,7 @@ stdenv.mkDerivation ({
     done
 
     echo setupCompileFlags: $setupCompileFlags
-    ghc $setupCompileFlags --make -o Setup -odir $TMPDIR -hidir $TMPDIR $i
+    ${setupCompiler} $setupCompileFlags --make -o Setup -odir $TMPDIR -hidir $TMPDIR $i
 
     runHook postCompileBuildDriver
   '';
@@ -187,8 +166,6 @@ stdenv.mkDerivation ({
   configurePhase = ''
     runHook preConfigure
 
-    unset GHC_PACKAGE_PATH      # Cabal complains if this variable is set during configure.
-
     echo configureFlags: $configureFlags
     ./Setup configure $configureFlags 2>&1 | ${coreutils}/bin/tee "$NIX_BUILD_TOP/cabal-configure.log"
     if ${gnugrep}/bin/egrep -q '^Warning:.*depends on multiple versions' "$NIX_BUILD_TOP/cabal-configure.log"; then
@@ -196,8 +173,6 @@ stdenv.mkDerivation ({
       exit 1
     fi
 
-    export GHC_PACKAGE_PATH="$packageConfDir:"
-
     runHook postConfigure
   '';
 
@@ -226,8 +201,8 @@ stdenv.mkDerivation ({
   installPhase = ''
     runHook preInstall
 
-    ${if !hasActiveLibrary then "./Setup install" else ''
-      ./Setup copy
+    ./Setup copy
+    ${optionalString hasActiveLibrary ''
       local packageConfDir="$out/lib/${ghc.name}/package.conf.d"
       local packageConfFile="$packageConfDir/${pname}-${version}.conf"
       mkdir -p "$packageConfDir"
@@ -245,30 +220,11 @@ stdenv.mkDerivation ({
     runHook postInstall
   '';
 
-  passthru = passthru // {
-
-    inherit pname version;
-
-    env = stdenv.mkDerivation {
-      name = "interactive-${optionalString hasActiveLibrary "haskell-"}${pname}-${version}-environment";
-      nativeBuildInputs = [ ghcEnv systemBuildInputs ];
-      LANG = "en_US.UTF-8";
-      LOCALE_ARCHIVE = optionalString stdenv.isLinux "${glibcLocales}/lib/locale/locale-archive";
-      shellHook = ''
-        export NIX_GHC="${ghcEnv}/bin/ghc"
-        export NIX_GHCPKG="${ghcEnv}/bin/ghc"
-        export NIX_GHC_DOCDIR="${ghcEnv}/share/doc/ghc/html"
-        export NIX_GHC_LIBDIR="${ghcEnv}/lib/${ghcEnv.name}"
-      '';
-      buildCommand = ''
-        echo >&2 ""
-        echo >&2 "*** Haskell 'env' attributes are intended for interactive nix-shell sessions, not for building! ***"
-        echo >&2 ""
-        exit 1
-      '';
-    };
+  shellHook = ''
+    runHook setupCompilerEnvironmentPhase
+  '';
 
-  };
+  passthru = passthru // { inherit pname version; };
 
   meta = { inherit homepage license platforms; }
          // optionalAttrs broken               { inherit broken; }
diff --git a/pkgs/development/haskell-modules/with-packages-builder.nix b/pkgs/development/haskell-modules/with-packages-builder.nix
new file mode 100644
index 000000000000..1e8de861ff47
--- /dev/null
+++ b/pkgs/development/haskell-modules/with-packages-builder.nix
@@ -0,0 +1,57 @@
+{ ghc, lib, makeWrapper, perl }:
+let
+  ghc761OrLater = lib.versionOlder "7.6.1" ghc.version;
+  packageDBFlag = if ghc761OrLater then "--global-package-db" else "--global-conf";
+  libDir        = "$out/lib/ghc-${ghc.version}";
+  docDir        = "$out/share/doc/ghc/html";
+  packageCfgDir = "${libDir}/package.conf.d";
+in { ignoreCollisions, paths }:
+if paths == [] then "ln -s ${ghc} $out" else ''
+export pathsToLink="/"
+export manifest=""
+export paths="${lib.concatStringsSep " " (paths ++ [ghc])}"
+export ignoreCollisions="${builtins.toString ignoreCollisions}"
+. ${makeWrapper}/nix-support/setup-hook
+
+${perl}/bin/perl -w ${../../build-support/buildenv/builder.pl}
+
+if test -L "$out/bin"; then
+  binTarget="$(readlink -f "$out/bin")"
+  rm "$out/bin"
+  cp -r "$binTarget" "$out/bin"
+  chmod u+w "$out/bin"
+fi
+
+for prg in ghc ghci ghc-${ghc.version} ghci-${ghc.version}; do
+  rm -f $out/bin/$prg
+  makeWrapper ${ghc}/bin/$prg $out/bin/$prg         \
+    --add-flags '"-B$NIX_GHC_LIBDIR"'               \
+    --set "NIX_GHC"        "$out/bin/ghc"           \
+    --set "NIX_GHCPKG"     "$out/bin/ghc-pkg"       \
+    --set "NIX_GHC_DOCDIR" "${docDir}"              \
+    --set "NIX_GHC_LIBDIR" "${libDir}"
+done
+
+for prg in runghc runhaskell; do
+  rm -f $out/bin/$prg
+  makeWrapper ${ghc}/bin/$prg $out/bin/$prg         \
+    --add-flags "-f $out/bin/ghc"                   \
+    --set "NIX_GHC"        "$out/bin/ghc"           \
+    --set "NIX_GHCPKG"     "$out/bin/ghc-pkg"       \
+    --set "NIX_GHC_DOCDIR" "${docDir}"              \
+    --set "NIX_GHC_LIBDIR" "${libDir}"
+done
+
+for prg in ghc-pkg ghc-pkg-${ghc.version}; do
+  rm -f $out/bin/$prg
+  makeWrapper ${ghc}/bin/$prg $out/bin/$prg --add-flags "${packageDBFlag}=${packageCfgDir}"
+done
+
+export NIX_GHC=$out/bin/ghc
+export NIC_GHCPKG=$out/bin/ghc-pkg
+export NIX_GHC_DOCDIR="${docDir}"
+export NIX_GHC_LIBDIR="${libDir}"
+
+$out/bin/ghc-pkg recache
+$out/bin/ghc-pkg check
+''
diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
index 2824296c08fc..c078bd9fe745 100644
--- a/pkgs/development/haskell-modules/with-packages-wrapper.nix
+++ b/pkgs/development/haskell-modules/with-packages-wrapper.nix
@@ -1,7 +1,4 @@
-{ stdenv, ghc, packages, buildEnv, makeWrapper, ignoreCollisions ? false }:
-
-# This wrapper works only with GHC 6.12 or later.
-assert stdenv.lib.versionOlder "6.12" ghc.version;
+{ runCommand, lib, version, meta, withPackagesBuilder, packages, ignoreCollisions ? false }:
 
 # It's probably a good idea to include the library "ghc-paths" in the
 # compiler environment, because we have a specially patched version of
@@ -24,59 +21,8 @@ assert stdenv.lib.versionOlder "6.12" ghc.version;
 #     eval $(grep export ~/.nix-profile/bin/ghc)
 #   fi
 
-let
-  ghc761OrLater = stdenv.lib.versionOlder "7.6.1" ghc.version;
-  packageDBFlag = if ghc761OrLater then "--global-package-db" else "--global-conf";
-  libDir        = "$out/lib/ghc-${ghc.version}";
-  docDir        = "$out/share/doc/ghc/html";
-  packageCfgDir = "${libDir}/package.conf.d";
-  isHaskellPkg  = x: (x ? pname) && (x ? version) && (x ? env);
-  paths         = stdenv.lib.filter isHaskellPkg (stdenv.lib.closePropagation packages);
-in
-if paths == [] then ghc else
-buildEnv {
-  inherit (ghc) name;
-  paths = paths ++ [ghc];
+runCommand "buildHaskellEnv" { inherit version meta; preferLocalBuild = true; }
+(withPackagesBuilder {
+  paths = lib.filter (x: (x ? pname) && (x ? version)) (lib.closePropagation packages);
   inherit ignoreCollisions;
-  postBuild = ''
-    . ${makeWrapper}/nix-support/setup-hook
-
-    if test -L "$out/bin"; then
-      binTarget="$(readlink -f "$out/bin")"
-      rm "$out/bin"
-      cp -r "$binTarget" "$out/bin"
-      chmod u+w "$out/bin"
-    fi
-
-    for prg in ghc ghci ghc-${ghc.version} ghci-${ghc.version}; do
-      rm -f $out/bin/$prg
-      makeWrapper ${ghc}/bin/$prg $out/bin/$prg         \
-        --add-flags '"-B$NIX_GHC_LIBDIR"'               \
-        --set "NIX_GHC"        "$out/bin/ghc"           \
-        --set "NIX_GHCPKG"     "$out/bin/ghc-pkg"       \
-        --set "NIX_GHC_DOCDIR" "${docDir}"              \
-        --set "NIX_GHC_LIBDIR" "${libDir}"
-    done
-
-    for prg in runghc runhaskell; do
-      rm -f $out/bin/$prg
-      makeWrapper ${ghc}/bin/$prg $out/bin/$prg         \
-        --add-flags "-f $out/bin/ghc"                   \
-        --set "NIX_GHC"        "$out/bin/ghc"           \
-        --set "NIX_GHCPKG"     "$out/bin/ghc-pkg"       \
-        --set "NIX_GHC_DOCDIR" "${docDir}"              \
-        --set "NIX_GHC_LIBDIR" "${libDir}"
-    done
-
-    for prg in ghc-pkg ghc-pkg-${ghc.version}; do
-      rm -f $out/bin/$prg
-      makeWrapper ${ghc}/bin/$prg $out/bin/$prg --add-flags "${packageDBFlag}=${packageCfgDir}"
-    done
-
-    $out/bin/ghc-pkg recache
-    $out/bin/ghc-pkg check
-  '';
-} // {
-  preferLocalBuild = true;
-  inherit (ghc) version meta;
-}
+})
