From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskell: Clean up function parameters
Date: Wed, 04 Jul 2018 11:54:51 +0000
Message-ID: <43017.patch.2990d81f65ed@nixpkgs.nixlore.dev>
In-Reply-To: <43017@nixpkgs.nixlore.dev>
References: <43017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43017/commits/2990d81f65ed3e06f7bfbaeb3084fe5c35dc24ad
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Rename `ghc` to `compiler`.
* Explicitly pass native compiler where needed.
* Always use explicitly passed compiler, never pull it from the haskell
package set.
---
 pkgs/development/compilers/ghc/8.2.2.nix      | 11 ++-
 pkgs/development/haskell-modules/default.nix  |  6 +-
 .../haskell-modules/generic-builder.nix       | 87 ++++++++++---------
 .../haskell-modules/make-package-set.nix      | 43 +++++----
 pkgs/top-level/haskell-packages.nix           | 54 +++++++-----
 5 files changed, 111 insertions(+), 90 deletions(-)

diff --git a/pkgs/development/compilers/ghc/8.2.2.nix b/pkgs/development/compilers/ghc/8.2.2.nix
index fefd07b12043..b2cfb9b0d56a 100644
--- a/pkgs/development/compilers/ghc/8.2.2.nix
+++ b/pkgs/development/compilers/ghc/8.2.2.nix
@@ -2,7 +2,7 @@
 , buildPlatform, hostPlatform, targetPlatform
 
 # build-tools
-, bootPkgs, alex, happy, hscolour
+, compiler, alex, happy, hscolour
 , autoconf, autoreconfHook, automake, coreutils, fetchurl, fetchpatch, perl, python3, sphinx
 , runCommand
 
@@ -35,8 +35,6 @@
 }:
 
 let
-  inherit (bootPkgs) ghc;
-
   # TODO(@Ericson2314) Make unconditional
   targetPrefix = stdenv.lib.optionalString
     (targetPlatform != hostPlatform)
@@ -180,7 +178,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     autoconf autoreconfHook automake perl python3 sphinx
-    ghc alex happy hscolour
+    compiler
+    alex happy hscolour
   ];
 
   # For building runtime libs
@@ -221,7 +220,7 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = {
-    inherit bootPkgs targetPrefix;
+    inherit targetPrefix;
 
     inherit llvmPackages;
     inherit enableShared;
@@ -234,7 +233,7 @@ stdenv.mkDerivation rec {
     homepage = http://haskell.org/ghc;
     description = "The Glasgow Haskell Compiler";
     maintainers = with stdenv.lib.maintainers; [ marcweber andres peti ];
-    inherit (ghc.meta) license platforms;
+    inherit (compiler.meta) license platforms;
   };
 
 }
diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
index 7b512e46da80..08dd549542d3 100644
--- a/pkgs/development/haskell-modules/default.nix
+++ b/pkgs/development/haskell-modules/default.nix
@@ -1,5 +1,5 @@
-{ pkgs, stdenv, lib, haskellLib, ghc, all-cabal-hashes
-, buildHaskellPackages
+{ pkgs, stdenv, lib, haskellLib, compiler, all-cabal-hashes
+, buildCompiler, buildHaskellPackages
 , compilerConfig ? (self: super: {})
 , packageSetConfig ? (self: super: {})
 , overrides ? (self: super: {})
@@ -15,7 +15,7 @@ let
 
   haskellPackages = pkgs.callPackage makePackageSet {
     package-set = initialPackages;
-    inherit stdenv haskellLib ghc buildHaskellPackages extensible-self all-cabal-hashes;
+    inherit stdenv haskellLib compiler buildCompiler buildHaskellPackages extensible-self all-cabal-hashes;
   };
 
   commonConfiguration = configurationCommon { inherit pkgs haskellLib; };
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 9ac88dca83e3..0ab33c332505 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -1,4 +1,5 @@
-{ stdenv, buildPackages, buildHaskellPackages, ghc
+{ stdenv, buildPackages, buildHaskellPackages
+, compiler, compilerWithPackages, buildCompiler
 , jailbreak-cabal, hscolour, cpphs, nodejs
 , buildPlatform, hostPlatform
 }:
@@ -11,7 +12,7 @@ let
 in
 
 { pname
-, dontStrip ? (ghc.isGhcjs or false)
+, dontStrip ? (compiler.isGhcjs or false)
 , version, revision ? null
 , sha256 ? null
 , src ? fetchurl { url = "mirror://hackage/${pname}-${version}.tar.gz"; inherit sha256; }
@@ -21,7 +22,7 @@ in
 , configureFlags ? []
 , buildFlags ? []
 , description ? ""
-, doCheck ? !isCross && stdenv.lib.versionOlder "7.4" ghc.version
+, doCheck ? !isCross && stdenv.lib.versionOlder "7.4" compiler.version
 , doBenchmark ? false
 , doHoogle ? true
 , editedCabalFile ? null
@@ -30,10 +31,10 @@ in
 , profilingDetail ? "all-functions"
 # TODO enable shared libs for cross-compiling
 , enableSharedExecutables ? false
-, enableSharedLibraries ? (ghc.enableShared or false)
+, enableSharedLibraries ? (compiler.enableShared or false)
 , enableDeadCodeElimination ? (!stdenv.isDarwin)  # TODO: use -dead_strip for darwin
 , enableStaticLibraries ? !hostPlatform.isWindows
-, enableHsc2hsViaAsm ? hostPlatform.isWindows && stdenv.lib.versionAtLeast ghc.version "8.4"
+, enableHsc2hsViaAsm ? hostPlatform.isWindows && stdenv.lib.versionAtLeast compiler.version "8.4"
 , extraLibraries ? [], librarySystemDepends ? [], executableSystemDepends ? []
 # On macOS, statically linking against system frameworks is not supported;
 # see https://developer.apple.com/library/content/qa/qa1118/_index.html
@@ -48,7 +49,7 @@ in
 , license
 , maintainers ? []
 , doCoverage ? false
-, doHaddock ? !(ghc.isHaLVM or false)
+, doHaddock ? !(compiler.isHaLVM or false)
 , passthru ? {}
 , pkgconfigDepends ? [], libraryPkgconfigDepends ? [], executablePkgconfigDepends ? [], testPkgconfigDepends ? [], benchmarkPkgconfigDepends ? []
 , testDepends ? [], testHaskellDepends ? [], testSystemDepends ? [], testFrameworkDepends ? []
@@ -66,7 +67,7 @@ in
 , shellHook ? ""
 , coreSetup ? false # Use only core packages to build Setup.hs.
 , useCpphs ? false
-, hardeningDisable ? stdenv.lib.optional (ghc.isHaLVM or false) "all"
+, hardeningDisable ? stdenv.lib.optional (compiler.isHaLVM or false) "all"
 , enableSeparateDataOutput ? false
 , enableSeparateDocOutput ? doHaddock
 } @ args:
@@ -82,9 +83,9 @@ let
   inherit (stdenv.lib) optional optionals optionalString versionOlder versionAtLeast
                        concatStringsSep enableFeature optionalAttrs toUpper;
 
-  isGhcjs = ghc.isGhcjs or false;
-  isHaLVM = ghc.isHaLVM or false;
-  packageDbFlag = if isGhcjs || isHaLVM || versionOlder "7.6" ghc.version
+  isGhcjs = compiler.isGhcjs or false;
+  isHaLVM = compiler.isHaLVM or false;
+  packageDbFlag = if isGhcjs || isHaLVM || versionOlder "7.6" compiler.version
                   then "package-db"
                   else "package-conf";
 
@@ -92,8 +93,8 @@ let
   #
   # Same as our GHC, unless we're cross, in which case it is native GHC with the
   # same version, or ghcjs, in which case its the ghc used to build ghcjs.
-  nativeGhc = buildHaskellPackages.ghc;
-  nativePackageDbFlag = if versionOlder "7.6" nativeGhc.version
+  nativeCompiler = buildCompiler;
+  nativePackageDbFlag = if versionOlder "7.6" nativeCompiler.version
                         then "package-db"
                         else "package-conf";
 
@@ -117,15 +118,15 @@ let
   # We cannot enable -j<n> parallelism for libraries because GHC is far more
   # likely to generate a non-determistic library ID in that case. Further
   # details are at <https://github.com/peti/ghc-library-id-bug>.
-  enableParallelBuilding = (versionOlder "7.8" ghc.version && !hasActiveLibrary) || versionOlder "8.0.1" ghc.version;
+  enableParallelBuilding = (versionOlder "7.8" compiler.version && !hasActiveLibrary) || versionOlder "8.0.1" compiler.version;
 
   crossCabalFlags = [
-    "--with-ghc=${ghc.targetPrefix}ghc"
-    "--with-ghc-pkg=${ghc.targetPrefix}ghc-pkg"
+    "--with-ghc=${compiler.targetPrefix}ghc"
+    "--with-ghc-pkg=${compiler.targetPrefix}ghc-pkg"
     "--with-gcc=${stdenv.cc.targetPrefix}cc"
     "--with-ld=${stdenv.cc.bintools.targetPrefix}ld"
     # use the one that comes with the cross compiler.
-    "--with-hsc2hs=${ghc.targetPrefix}hsc2hs"
+    "--with-hsc2hs=${compiler.targetPrefix}hsc2hs"
     "--with-strip=${stdenv.cc.bintools.targetPrefix}strip"
   ] ++ optionals (!isHaLVM) [
     "--hsc2hs-option=--cross-compile"
@@ -139,26 +140,26 @@ let
 
   defaultConfigureFlags = [
     "--verbose" "--prefix=$out" "--libdir=\\$prefix/lib/\\$compiler" "--libsubdir=\\$pkgid"
-    (optionalString enableSeparateDataOutput "--datadir=$data/share/${ghc.name}")
+    (optionalString enableSeparateDataOutput "--datadir=$data/share/${compiler.name}")
     (optionalString enableSeparateDocOutput "--docdir=${docdir "$doc"}")
     "--with-gcc=$CC" # Clang won't work without that extra information.
     "--package-db=$packageConfDir"
-    (optionalString (enableSharedExecutables && stdenv.isLinux) "--ghc-option=-optl=-Wl,-rpath=$out/lib/${ghc.name}/${pname}-${version}")
+    (optionalString (enableSharedExecutables && stdenv.isLinux) "--ghc-option=-optl=-Wl,-rpath=$out/lib/${compiler.name}/${pname}-${version}")
     (optionalString (enableSharedExecutables && stdenv.isDarwin) "--ghc-option=-optl=-Wl,-headerpad_max_install_names")
     (optionalString enableParallelBuilding "--ghc-option=-j$NIX_BUILD_CORES")
     (optionalString useCpphs "--with-cpphs=${cpphs}/bin/cpphs --ghc-options=-cpp --ghc-options=-pgmP${cpphs}/bin/cpphs --ghc-options=-optP--cpp")
-    (enableFeature (enableDeadCodeElimination && !hostPlatform.isAarch32 && !hostPlatform.isAarch64 && (versionAtLeast "8.0.1" ghc.version)) "split-objs")
+    (enableFeature (enableDeadCodeElimination && !hostPlatform.isAarch32 && !hostPlatform.isAarch64 && (versionAtLeast "8.0.1" compiler.version)) "split-objs")
     (enableFeature enableLibraryProfiling "library-profiling")
-    (optionalString ((enableExecutableProfiling || enableLibraryProfiling) && versionOlder "8" ghc.version) "--profiling-detail=${profilingDetail}")
-    (enableFeature enableExecutableProfiling (if versionOlder ghc.version "8" then "executable-profiling" else "profiling"))
+    (optionalString ((enableExecutableProfiling || enableLibraryProfiling) && versionOlder "8" compiler.version) "--profiling-detail=${profilingDetail}")
+    (enableFeature enableExecutableProfiling (if versionOlder compiler.version "8" then "executable-profiling" else "profiling"))
     (enableFeature enableSharedLibraries "shared")
-    (optionalString (versionAtLeast ghc.version "7.10") (enableFeature doCoverage "coverage"))
-    (optionalString (versionOlder "8.4" ghc.version) (enableFeature enableStaticLibraries "static"))
-    (optionalString (isGhcjs || versionOlder "7.4" ghc.version) (enableFeature enableSharedExecutables "executable-dynamic"))
-    (optionalString (isGhcjs || versionOlder "7" ghc.version) (enableFeature doCheck "tests"))
+    (optionalString (versionAtLeast compiler.version "7.10") (enableFeature doCoverage "coverage"))
+    (optionalString (versionOlder "8.4" compiler.version) (enableFeature enableStaticLibraries "static"))
+    (optionalString (isGhcjs || versionOlder "7.4" compiler.version) (enableFeature enableSharedExecutables "executable-dynamic"))
+    (optionalString (isGhcjs || versionOlder "7" compiler.version) (enableFeature doCheck "tests"))
     "--enable-library-vanilla"  # TODO: Should this be configurable?
     "--enable-library-for-ghci" # TODO: Should this be configurable?
-  ] ++ optionals (enableDeadCodeElimination && (stdenv.lib.versionOlder "8.0.1" ghc.version)) [
+  ] ++ optionals (enableDeadCodeElimination && (stdenv.lib.versionOlder "8.0.1" compiler.version)) [
      "--ghc-option=-split-sections"
   ] ++ optionals isGhcjs [
     "--ghcjs"
@@ -168,9 +169,9 @@ let
 
   setupCompileFlags = [
     (optionalString (!coreSetup) "-${nativePackageDbFlag}=$setupPackageConfDir")
-    (optionalString (isGhcjs || isHaLVM || versionOlder "7.8" ghc.version) "-j$NIX_BUILD_CORES")
+    (optionalString (isGhcjs || isHaLVM || versionOlder "7.8" compiler.version) "-j$NIX_BUILD_CORES")
     # https://github.com/haskell/cabal/issues/2398
-    (optionalString (versionOlder "7.10" ghc.version && !isHaLVM) "-threaded")
+    (optionalString (versionOlder "7.10" compiler.version && !isHaLVM) "-threaded")
   ];
 
   isHaskellPkg = x: (x ? pname) && (x ? version) && (x ? env);
@@ -179,8 +180,8 @@ let
   allPkgconfigDepends = pkgconfigDepends ++ libraryPkgconfigDepends ++ executablePkgconfigDepends ++
                         optionals doCheck testPkgconfigDepends ++ optionals doBenchmark benchmarkPkgconfigDepends;
 
-  depsBuildBuild = [ nativeGhc ];
-  nativeBuildInputs = [ ghc removeReferencesTo ] ++ optional (allPkgconfigDepends != []) pkgconfig ++
+  depsBuildBuild = [ nativeCompiler ];
+  nativeBuildInputs = [ compiler removeReferencesTo ] ++ optional (allPkgconfigDepends != []) pkgconfig ++
                       setupHaskellDepends ++
                       buildTools ++ libraryToolDepends ++ executableToolDepends;
   propagatedBuildInputs = buildDepends ++ libraryHaskellDepends ++ executableHaskellDepends ++ libraryFrameworkDepends;
@@ -195,16 +196,16 @@ let
   systemBuildInputs = stdenv.lib.filter isSystemPkg allBuildInputs;
 
   # When not cross compiling, also include Setup.hs dependencies.
-  ghcEnv = ghc.withPackages (p:
+  ghcEnv = compilerWithPackages (p:
     haskellBuildInputs ++ stdenv.lib.optional (!isCross) setupHaskellDepends);
 
   setupCommand = "./Setup";
 
   ghcCommand' = if isGhcjs then "ghcjs" else "ghc";
-  ghcCommand = "${ghc.targetPrefix}${ghcCommand'}";
+  ghcCommand = "${compiler.targetPrefix}${ghcCommand'}";
   ghcCommandCaps= toUpper ghcCommand';
 
-  nativeGhcCommand = "${nativeGhc.targetPrefix}ghc";
+  nativeGhcCommand = "${nativeCompiler.targetPrefix}ghc";
 
   buildPkgDb = ghcName: packageConfDir: ''
     if [ -d "$p/lib/${ghcName}/package.conf.d" ]; then
@@ -250,7 +251,7 @@ stdenv.mkDerivation ({
   setupCompilerEnvironmentPhase = ''
     runHook preSetupCompilerEnvironment
 
-    echo "Build with ${ghc}."
+    echo "Build with ${compiler}."
     ${optionalString (hasActiveLibrary && hyperlinkSource) "export PATH=${hscolour}/bin:$PATH"}
 
     setupPackageConfDir="$TMPDIR/setup-package.conf.d"
@@ -267,14 +268,14 @@ stdenv.mkDerivation ({
   # pkgs* arrays defined in stdenv/setup.hs
   + ''
     for p in "''${pkgsBuildBuild[@]}" "''${pkgsBuildHost[@]}" "''${pkgsBuildTarget[@]}"; do
-      ${buildPkgDb nativeGhc.name "$setupPackageConfDir"}
+      ${buildPkgDb nativeCompiler.name "$setupPackageConfDir"}
     done
     ${nativeGhcCommand}-pkg --${nativePackageDbFlag}="$setupPackageConfDir" recache
   ''
   # For normal components
   + ''
     for p in "''${pkgsHostHost[@]}" "''${pkgsHostTarget[@]}"; do
-      ${buildPkgDb ghc.name "$packageConfDir"}
+      ${buildPkgDb compiler.name "$packageConfDir"}
       if [ -d "$p/include" ]; then
         configureFlags+=" --extra-include-dirs=$p/include"
       fi
@@ -283,7 +284,7 @@ stdenv.mkDerivation ({
       fi
     ''
     # It is not clear why --extra-framework-dirs does work fine on Linux
-    + optionalString (!buildPlatform.isDarwin || versionAtLeast nativeGhc.version "8.0") ''
+    + optionalString (!buildPlatform.isDarwin || versionAtLeast nativeCompiler.version "8.0") ''
       if [[ -d "$p/Library/Frameworks" ]]; then
         configureFlags+=" --extra-framework-dirs=$p/Library/Frameworks"
       fi
@@ -377,7 +378,7 @@ stdenv.mkDerivation ({
 
     ${if !hasActiveLibrary then "${setupCommand} install" else ''
       ${setupCommand} copy
-      local packageConfDir="$out/lib/${ghc.name}/package.conf.d"
+      local packageConfDir="$out/lib/${compiler.name}/package.conf.d"
       local packageConfFile="$packageConfDir/${pname}-${version}.conf"
       mkdir -p "$packageConfDir"
       ${setupCommand} register --gen-pkg-config=$packageConfFile
@@ -400,9 +401,9 @@ stdenv.mkDerivation ({
       done
     ''}
     ${optionalString doCoverage "mkdir -p $out/share && cp -r dist/hpc $out/share"}
-    ${optionalString (enableSharedExecutables && isExecutable && !isGhcjs && stdenv.isDarwin && stdenv.lib.versionOlder ghc.version "7.10") ''
+    ${optionalString (enableSharedExecutables && isExecutable && !isGhcjs && stdenv.isDarwin && stdenv.lib.versionOlder compiler.version "7.10") ''
       for exe in "$out/bin/"* ; do
-        install_name_tool -add_rpath "$out/lib/ghc-${ghc.version}/${pname}-${version}" "$exe"
+        install_name_tool -add_rpath "$out/lib/ghc-${compiler.version}/${pname}-${version}" "$exe"
       done
     ''}
 
@@ -421,7 +422,7 @@ stdenv.mkDerivation ({
 
     inherit pname version;
 
-    compiler = ghc;
+    inherit compiler;
 
     isHaskellLibrary = hasActiveLibrary;
 
@@ -445,8 +446,8 @@ stdenv.mkDerivation ({
         # TODO: is this still valid?
         export NIX_${ghcCommandCaps}_DOCDIR="${ghcEnv}/share/doc/ghc/html"
         ${if isHaLVM
-            then ''export NIX_${ghcCommandCaps}_LIBDIR="${ghcEnv}/lib/HaLVM-${ghc.version}"''
-            else ''export NIX_${ghcCommandCaps}_LIBDIR="${ghcEnv}/lib/${ghcCommand}-${ghc.version}"''}
+            then ''export NIX_${ghcCommandCaps}_LIBDIR="${ghcEnv}/lib/HaLVM-${compiler.version}"''
+            else ''export NIX_${ghcCommandCaps}_LIBDIR="${ghcEnv}/lib/${ghcCommand}-${compiler.version}"''}
         ${shellHook}
       '';
     };
diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index a54967c4e45e..2442fe20abef 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -20,7 +20,10 @@
   all-cabal-hashes
 
 , # compiler to use
-  ghc
+  compiler
+
+, # native compiler to use
+  buildCompiler
 
 , # A function that takes `{ pkgs, stdenv, callPackage }` as the first arg and
   # `self` as second, and returns a set of haskell packages
@@ -44,7 +47,9 @@ let
     inherit stdenv;
     nodejs = buildPackages.nodejs-slim;
     inherit buildHaskellPackages;
-    inherit (self) ghc;
+    inherit compiler;
+    compilerWithPackages = ghcWithPackages;
+    inherit buildCompiler;
     inherit (buildHaskellPackages) jailbreak-cabal;
     hscolour = overrideCabal buildHaskellPackages.hscolour (drv: {
       isLibrary = false;
@@ -102,10 +107,21 @@ let
   callPackage = drv: args: callPackageWithScope defaultScope drv args;
 
   withPackages = packages: buildPackages.callPackage ./with-packages-wrapper.nix {
-    inherit (self) ghc llvmPackages;
+    inherit (self) llvmPackages;
+    inherit compiler;
     inherit packages;
   };
 
+  ghcWithPackages = selectFrom: withPackages (selectFrom self);
+
+  ghcWithHoogle = selectFrom:
+    let
+      packages = selectFrom self;
+      hoogle = callPackage ./hoogle.nix {
+        inherit packages;
+      };
+    in withPackages (packages ++ [ hoogle ]);
+
   haskellSrc2nix = { name, src, sha256 ? null, extraCabal2nixOptions ? "" }:
     let
       sha256Arg = if isNull sha256 then "--sha256=" else ''--sha256="${sha256}"'';
@@ -119,7 +135,7 @@ let
       installPhase = ''
         export HOME="$TMP"
         mkdir -p "$out"
-        cabal2nix --compiler=${self.ghc.haskellCompilerName} --system=${hostPlatform.system} ${sha256Arg} "${src}" ${extraCabal2nixOptions} > "$out/default.nix"
+        cabal2nix --compiler=${compiler.haskellCompilerName} --system=${hostPlatform.system} ${sha256Arg} "${src}" ${extraCabal2nixOptions} > "$out/default.nix"
       '';
   };
 
@@ -197,15 +213,8 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
         .callCabal2nix (builtins.baseNameOf root) root {};
       in if returnShellEnv then (modifier drv).env else modifier drv;
 
-    ghcWithPackages = selectFrom: withPackages (selectFrom self);
-
-    ghcWithHoogle = selectFrom:
-      let
-        packages = selectFrom self;
-        hoogle = callPackage ./hoogle.nix {
-          inherit packages;
-        };
-      in withPackages (packages ++ [ hoogle ]);
+    inherit ghcWithPackages;
+    inherit ghcWithHoogle;
 
     # Returns a derivation whose environment contains a GHC with only
     # the dependencies of packages listed in `packages`, not the
@@ -243,7 +252,7 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
             (input: pkgs.lib.all (p: input.outPath != p.outPath) selected)
             (pkgs.lib.concatMap (p: p.haskellBuildInputs) packageInputs);
         systemInputs = pkgs.lib.concatMap (p: p.systemBuildInputs) packageInputs;
-        withPackages = if withHoogle then self.ghcWithHoogle else self.ghcWithPackages;
+        withPackages = if withHoogle then ghcWithHoogle else ghcWithPackages;
         mkDrvArgs = builtins.removeAttrs args ["packages" "withHoogle"];
       in pkgs.stdenv.mkDerivation (mkDrvArgs // {
         name = "ghc-shell-for-packages";
@@ -253,9 +262,9 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
         installPhase = "echo $nativeBuildInputs $buildInputs > $out";
       });
 
-    ghc = ghc // {
-      withPackages = self.ghcWithPackages;
-      withHoogle = self.ghcWithHoogle;
+    ghc = compiler // {
+      withPackages = ghcWithPackages;
+      withHoogle = ghcWithHoogle;
     };
 
   }
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index ec4715380954..0196b3be73a6 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -37,6 +37,8 @@ let
     });
   };
 
+  bh = buildPackages.haskell;
+
 in rec {
   lib = haskellLib;
 
@@ -58,9 +60,9 @@ in rec {
       buildLlvmPackages = buildPackages.llvmPackages_37;
       llvmPackages = pkgs.llvmPackages_37;
     };
-    ghc822 = callPackage ../development/compilers/ghc/8.2.2.nix rec {
-      bootPkgs = packages.ghc821Binary;
-      inherit (bootPkgs) hscolour alex happy;
+    ghc822 = callPackage ../development/compilers/ghc/8.2.2.nix {
+      compiler = bh.compiler.ghc821Binary;
+      inherit (bh.packages.ghc821Binary) hscolour alex happy;
       inherit buildPlatform targetPlatform;
       sphinx = pkgs.python3Packages.sphinx;
       buildLlvmPackages = buildPackages.llvmPackages_39;
@@ -115,68 +117,78 @@ in rec {
   # Default overrides that are applied to all package sets.
   packageOverrides = self : super : {};
 
-  # Always get compilers from `buildPackages`
-  packages = let bh = buildPackages.haskell; in {
+  packages = {
 
     ghc7103 = callPackage ../development/haskell-modules {
+      buildCompiler = bh.compiler.ghc7103;
       buildHaskellPackages = bh.packages.ghc7103;
-      ghc = bh.compiler.ghc7103;
+      compiler = compiler.ghc7103;
       compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-7.10.x.nix { };
     };
     ghc7103Binary = callPackage ../development/haskell-modules {
+      buildCompiler = bh.compiler.ghc7103Binary;
       buildHaskellPackages = bh.packages.ghc7103Binary;
-      ghc = bh.compiler.ghc7103Binary;
+      compiler = compiler.ghc7103Binary;
       compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-7.10.x.nix { };
       packageSetConfig = bootstrapPackageSet;
     };
     ghc802 = callPackage ../development/haskell-modules {
+      buildCompiler = bh.compiler.ghc802;
       buildHaskellPackages = bh.packages.ghc802;
-      ghc = bh.compiler.ghc802;
+      compiler = compiler.ghc802;
       compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-8.0.x.nix { };
     };
     ghc821Binary = callPackage ../development/haskell-modules {
+      buildCompiler = bh.compiler.ghc821Binary;
       buildHaskellPackages = bh.packages.ghc821Binary;
-      ghc = bh.compiler.ghc821Binary;
+      compiler = compiler.ghc821Binary;
       compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-8.2.x.nix { };
       packageSetConfig = bootstrapPackageSet;
     };
     ghc822 = callPackage ../development/haskell-modules {
+      buildCompiler = bh.compiler.ghc822;
       buildHaskellPackages = bh.packages.ghc822;
-      ghc = bh.compiler.ghc822;
+      compiler = compiler.ghc822;
       compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-8.2.x.nix { };
     };
     ghc843 = callPackage ../development/haskell-modules {
+      buildCompiler = bh.compiler.ghc843;
       buildHaskellPackages = bh.packages.ghc843;
-      ghc = bh.compiler.ghc843;
+      compiler = compiler.ghc843;
       compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-8.4.x.nix { };
     };
     ghcHEAD = callPackage ../development/haskell-modules {
+      buildCompiler = bh.compiler.ghcHEAD;
       buildHaskellPackages = bh.packages.ghcHEAD;
-      ghc = bh.compiler.ghcHEAD;
+      compiler = compiler.ghcHEAD;
       compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-head.nix { };
     };
     ghcjs = packages.ghcjs82;
     ghcjs710 = callPackage ../development/haskell-modules rec {
-      buildHaskellPackages = ghc.bootPkgs;
-      ghc = bh.compiler.ghcjs710;
+      buildCompiler = bh.compiler.ghcjs710;
+      buildHaskellPackages = bh.packages.ghcjs710;
+      compiler = compiler.ghcjs710;
       compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-7.10.x.nix { };
       packageSetConfig = callPackage ../development/haskell-modules/configuration-ghcjs.nix { };
     };
     ghcjs80 = callPackage ../development/haskell-modules rec {
-      buildHaskellPackages = ghc.bootPkgs;
-      ghc = bh.compiler.ghcjs80;
+      buildCompiler = bh.compiler.ghcjs80;
+      buildHaskellPackages = bh.packages.ghcjs80;
+      copmiler = compiler.ghcjs80;
       compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-8.0.x.nix { };
       packageSetConfig = callPackage ../development/haskell-modules/configuration-ghcjs.nix { };
     };
     ghcjs82 = callPackage ../development/haskell-modules rec {
-      buildHaskellPackages = ghc.bootPkgs;
-      ghc = bh.compiler.ghcjs82;
+      buildCompiler = bh.compiler.ghcjs82;
+      buildHaskellPackages = bh.packages.ghcjs82;
+      compiler = compiler.ghcjs82;
       compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-8.2.x.nix { };
       packageSetConfig = callPackage ../development/haskell-modules/configuration-ghcjs.nix { };
     };
     ghcjs84 = callPackage ../development/haskell-modules rec {
-      buildHaskellPackages = ghc.bootPkgs;
-      ghc = bh.compiler.ghcjs84;
+      buildCompiler = bh.compiler.ghcjs84;
+      buildHaskellPackages = bh.packages.ghcjs84;
+      compiler = compiler.ghcjs84;
       compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-8.4.x.nix { };
       packageSetConfig = callPackage ../development/haskell-modules/configuration-ghcjs.nix { };
     };
@@ -188,7 +200,7 @@ in rec {
         (name: ! builtins.elem name integerSimpleExcludes)
         (pkgs.lib.attrNames packages);
     in pkgs.lib.genAttrs integerSimpleGhcNames (name: packages."${name}".override {
-      ghc = bh.compiler.integer-simple."${name}";
+      compiler = bh.compiler.integer-simple."${name}";
       overrides = _self : _super : {
         integer-simple = null;
         integer-gmp = null;
