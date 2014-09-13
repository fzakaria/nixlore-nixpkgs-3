From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] Update GHC wrapper to work with an un-patched GHC. Prepare Haskell build tools to work with different Haskell compiler.
Date: Sat, 13 Sep 2014 16:02:00 +0000
Message-ID: <4065.patch.115337f91040@nixpkgs.nixlore.dev>
In-Reply-To: <4065@nixpkgs.nixlore.dev>
References: <4065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4065/commits/115337f91040465cd5d409a6361f6fdcb2e0c23e
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cabal/default-new.nix      | 232 ++++++++++++++++++
 pkgs/build-support/cabal/default.nix          |  39 +--
 pkgs/build-support/cabal/ghc.nix              | 127 ++++++++++
 .../compilers/ghc/7.8.3-nixEnvVar.patch       |  32 ---
 pkgs/development/compilers/ghc/7.8.3.nix      |   2 -
 .../compilers/ghc/with-packages-new.nix       | 221 +++++++++++++++++
 .../compilers/ghc/with-packages.nix           | 158 ++----------
 .../development/compilers/ghc/wrapper-new.nix | 195 +++++++++++++++
 pkgs/development/compilers/ghc/wrapper.nix    | 191 +++++---------
 pkgs/top-level/haskell-defaults.nix           |  15 +-
 pkgs/top-level/haskell-packages.nix           |  39 +--
 11 files changed, 904 insertions(+), 347 deletions(-)
 create mode 100644 pkgs/build-support/cabal/default-new.nix
 create mode 100644 pkgs/build-support/cabal/ghc.nix
 delete mode 100644 pkgs/development/compilers/ghc/7.8.3-nixEnvVar.patch
 create mode 100644 pkgs/development/compilers/ghc/with-packages-new.nix
 create mode 100644 pkgs/development/compilers/ghc/wrapper-new.nix

diff --git a/pkgs/build-support/cabal/default-new.nix b/pkgs/build-support/cabal/default-new.nix
new file mode 100644
index 000000000000..2a01a9e3d0c9
--- /dev/null
+++ b/pkgs/build-support/cabal/default-new.nix
@@ -0,0 +1,232 @@
+# generic builder for Cabal packages
+{ stdenv, fetchurl, lib, pkgconfig, haskellCompiler, Cabal, jailbreakCabal, glibcLocales
+, gnugrep, coreutils, hscolour
+, enableLibraryProfiling ? false
+, enableSharedLibraries ? false
+, enableSharedExecutables ? false
+, enableStaticLibraries ? true
+, enableCheckPhase ? ((haskellCompiler.compilerName == "ghc") && (stdenv.lib.versionOlder "7.4" haskellCompiler.compilerVersion))
+, enableHyperlinkSource ? true
+, extension ? (self : super : {})
+}:
+
+let
+  enableFeature         = stdenv.lib.enableFeature;
+  versionOlder          = stdenv.lib.versionOlder;
+  optional              = stdenv.lib.optional;
+  optionals             = stdenv.lib.optionals;
+  optionalString        = stdenv.lib.optionalString;
+  filter                = stdenv.lib.filter;
+
+  defaultSetupHs        = builtins.toFile "Setup.hs" ''
+                            import Distribution.Simple
+                            main = defaultMain
+                          '';
+in
+
+let
+  # prepare callPackage with all alltributes defined above for importing the Haskell compiler specific build scripts
+  callBuildScript = lib.callPackageWith {inherit stdenv fetchurl lib pkgconfig haskellCompiler Cabal
+                                                 jailbreakCabal glibcLocales gnugrep coreutils hscolour
+                                                 enableLibraryProfiling enableSharedLibraries
+                                                 enableSharedExecutables enableStaticLibraries enableCheckPhase
+                                                 enableHyperlinkSource enableFeature versionOlder optional
+                                                 optionals optionalString filter defaultSetupHs;};
+in
+
+
+# Cabal shipped with GHC 6.12.4 or earlier doesn't know the "--enable-tests configure" flag.
+assert enableCheckPhase -> ((haskellCompiler.compilerName == "ghc") && (versionOlder "7" haskellCompiler.compilerVersion));
+
+# GHC prior to 7.4.x doesn't know the "--enable-executable-dynamic" flag.
+assert enableSharedExecutables -> ((haskellCompiler.compilerName == "ghc") && (versionOlder "7.4" haskellCompiler.compilerVersion));
+
+# Our GHC 6.10.x builds do not provide sharable versions of their core libraries.
+assert enableSharedLibraries -> ((haskellCompiler.compilerName == "ghc") && (versionOlder "6.12" haskellCompiler.compilerVersion));
+
+# Pure shared library builds don't work before GHC 7.8.x.
+assert !enableStaticLibraries -> ((haskellCompiler.compilerName == "ghc") && (versionOlder "7.7" haskellCompiler.compilerVersion));
+
+{
+  mkDerivation =
+    args : # arguments for the individual package, can modify the defaults
+    let # These attributes are removed in the end. This is in order not to spoil the build
+        # environment overly, but also to keep hash-backwards-compatible with the old cabal.nix.
+        internalAttrs = [
+          "internalAttrs" "buildDepends" "buildTools" "extraLibraries" "pkgconfigDepends"
+          "isLibrary" "isExecutable" "testDepends"
+        ];
+
+        # Compare compiler and its version againts the black- and whitelists of the package
+        passBWList = compiler: version: blacklist: whitelist:
+          if (((builtins.elem compiler blacklist) || (builtins.elem (compiler+"-"+version) blacklist))
+             && !((builtins.elem compiler whitelist) || (builtins.elem (compiler+"-"+version) whitelist)))
+          then false else true;
+
+        # Stuff happening after the user preferences have been processed. We remove
+        # internal attributes and strip null elements from the dependency lists, all
+        # in the interest of keeping hashes stable.
+        postprocess =
+          x : if passBWList haskellCompiler.compilerName haskellCompiler.compilerVersion x.compilerBlacklist x.compilerWhitelist
+              then
+                (removeAttrs x internalAttrs) // {
+                  buildInputs           = filter (y : ! (y == null)) x.buildInputs;
+                  propagatedBuildInputs = filter (y : ! (y == null)) x.propagatedBuildInputs;
+                  propagatedUserEnvPkgs = filter (y : ! (y == null)) x.propagatedUserEnvPkgs;
+                  doCheck               = enableCheckPhase && x.doCheck;
+                  hyperlinkSource       = enableHyperlinkSource && x.hyperlinkSource;
+                }
+              else
+                null;
+
+
+        defaults =
+          self : { # self is the final version of the attribute set
+
+            # pname should be defined by the client to be the package basename
+            # version should be defined by the client to be the package version
+
+            # fname is the internal full name of the package
+            fname = "${self.pname}-${self.version}";
+
+            # name is the external full name of the package; usually we prefix
+            # all packages with haskell- to avoid name clashes for libraries;
+            # if that is not desired (for applications), name can be set to
+            # fname.
+            name = if self.isLibrary then
+                     if enableLibraryProfiling && self.enableSharedLibraries then
+                       "haskell-${self.pname}-${haskellCompiler.compilerName}${haskellCompiler.compilerVersion}-${self.version}-profiling-shared"
+                     else if enableLibraryProfiling && !self.enableSharedLibraries then
+                       "haskell-${self.pname}-${haskellCompiler.compilerName}${haskellCompiler.compilerVersion}-${self.version}-profiling"
+                     else if !enableLibraryProfiling && self.enableSharedLibraries then
+                       "haskell-${self.pname}-${haskellCompiler.compilerName}${haskellCompiler.compilerVersion}-${self.version}-shared"
+                     else
+                       "haskell-${self.pname}-${haskellCompiler.compilerName}${haskellCompiler.compilerVersion}-${self.version}"
+                   else
+                     "${self.pname}-${self.version}";
+
+            # the default download location for Cabal packages is Hackage,
+            # you still have to specify the checksum
+            src = fetchurl {
+              url = "mirror://hackage/${self.pname}/${self.fname}.tar.gz";
+              inherit (self) sha256;
+            };
+
+            # default buildInputs are just ghc, if more buildInputs are required
+            # buildInputs can be extended by the client by using extraBuildInputs,
+            # but often propagatedBuildInputs is preferable anyway
+            buildInputs = [haskellCompiler Cabal] ++ self.extraBuildInputs;
+            extraBuildInputs = self.buildTools ++
+                               (optionals self.doCheck self.testDepends) ++
+                               (optional self.hyperlinkSource hscolour) ++
+                               (if self.pkgconfigDepends == [] then [] else [pkgconfig]) ++
+                               (if self.isLibrary then [] else self.buildDepends ++ self.extraLibraries ++ self.pkgconfigDepends);
+
+            # we make sure that propagatedBuildInputs is defined, so that we don't
+            # have to check for its existence
+            propagatedBuildInputs = if self.isLibrary then self.buildDepends ++ self.extraLibraries ++ self.pkgconfigDepends else [];
+
+            # By default, also propagate all dependencies to the user environment. This is required, otherwise packages would be broken, because
+            # GHC also needs all dependencies to be available.
+            propagatedUserEnvPkgs = if self.isLibrary then self.buildDepends else [];
+
+            # library directories that have to be added to the Cabal files
+            extraLibDirs = [];
+
+            # build-depends Cabal field
+            buildDepends = [];
+
+            # target(s) passed to the cabal build phase as an argument
+            buildTarget = "";
+
+            # build-depends Cabal fields stated in test-suite stanzas
+            testDepends = [];
+
+            # target(s) passed to the cabal test phase as an argument
+            testTarget = "";
+
+            # build-tools Cabal field
+            buildTools = [];
+
+            # extra-libraries Cabal field
+            extraLibraries = [];
+
+            # pkgconfig-depends Cabal field
+            pkgconfigDepends = [];
+
+            isLibrary = ! self.isExecutable;
+            isExecutable = false;
+            # wrap executables with GHC environment variables
+            # that seems useful when using ghc-paths, which is specially patched for Nix
+            wrapExecutables = false;
+
+            # ignore version restrictions on the build inputs that the cabal file might specify
+            jailbreak = false;
+
+            # pass the '--enable-split-objs' flag to cabal in the configure stage
+            enableSplitObjs = !stdenv.isDarwin;         # http://hackage.haskell.org/trac/ghc/ticket/4013
+
+            # pass the '--enable-tests' flag to cabal in the configure stage
+            # and run any regression test suites the package might have
+            doCheck = enableCheckPhase;
+
+            # pass the '--hyperlink-source' flag to ./Setup haddock
+            hyperlinkSource = enableHyperlinkSource;
+
+            # abort the build if the configure phase detects that the package
+            # depends on multiple versions of the same build input
+            strictConfigurePhase = true;
+
+            # Enable or disable the package for a particular compiler.
+            # The whitelist takes precedence over the blacklist.
+            # The compiler are matched by name, and by version, if given.
+            # E.g. "ghc-7.8.3" for a particular version of ghc, or "haste"
+            # for all versions of haste.
+            compilerWhitelist = [];
+            compilerBlacklist = ["haste"];
+
+            # pass the '--enable-library-vanilla' flag to cabal in the
+            # configure stage to enable building shared libraries
+            inherit enableStaticLibraries;
+
+            # pass the '--enable-shared' flag to cabal in the configure
+            # stage to enable building shared libraries
+            inherit enableSharedLibraries;
+
+            # pass the '--enable-executable-dynamic' flag to cabal in
+            # the configure stage to enable linking shared libraries
+            inherit enableSharedExecutables;
+
+            extraConfigureFlags = [
+              (enableFeature self.enableSplitObjs "split-objs")
+              (enableFeature enableLibraryProfiling "library-profiling")
+              (enableFeature self.enableSharedLibraries "shared")
+              (optional ((haskellCompiler.compilerName == "ghc") && (versionOlder "7" haskellCompiler.compilerVersion))
+                (enableFeature self.enableStaticLibraries "library-vanilla"))
+              (optional ((haskellCompiler.compilerName == "ghc") && (versionOlder "7.4" haskellCompiler.compilerVersion))
+                (enableFeature self.enableSharedExecutables "executable-dynamic"))
+              (optional ((haskellCompiler.compilerName == "ghc") && (versionOlder "7" haskellCompiler.compilerVersion))
+                (enableFeature self.doCheck "tests"))
+            ];
+
+            # GHC needs the locale configured during the Haddock phase.
+            LANG = "en_US.UTF-8";
+            LOCALE_ARCHIVE = optionalString stdenv.isLinux "${glibcLocales}/lib/locale/locale-archive";
+
+            # include compiler specific configurePhase, buildPhase, checkPhase and installPhase.
+            inherit (callBuildScript haskellCompiler.compilerCabalBuildScripts {self=self;}) configurePhase buildPhase checkPhase installPhase;
+
+            # We inherit stdenv and ghc so that they can be used in Cabal derivations.
+            # "ghc" is the lecacy name in the Cabal package definitions.
+            inherit stdenv;
+            ghc = haskellCompiler;
+          };
+
+      # generate the content for mkDerivation, or null if package can not be build
+      derivationContent = postprocess (let super = defaults self // args self;
+
+                                           self  = super // extension self super;
+                                       in self);
+    in
+      if isNull derivationContent then null else stdenv.mkDerivation derivationContent;
+}
diff --git a/pkgs/build-support/cabal/default.nix b/pkgs/build-support/cabal/default.nix
index a2f103f6d903..d73b4a1f364c 100644
--- a/pkgs/build-support/cabal/default.nix
+++ b/pkgs/build-support/cabal/default.nix
@@ -74,13 +74,13 @@ assert !enableStaticLibraries -> versionOlder "7.7" ghc.version;
             # fname.
             name = if self.isLibrary then
                      if enableLibraryProfiling && self.enableSharedLibraries then
-                       "haskell-${self.pname}-ghc${ghc.ghcPlain.version}-${self.version}-profiling-shared"
+                       "haskell-${self.pname}-ghc${ghc.ghc.version}-${self.version}-profiling-shared"
                      else if enableLibraryProfiling && !self.enableSharedLibraries then
-                       "haskell-${self.pname}-ghc${ghc.ghcPlain.version}-${self.version}-profiling"
+                       "haskell-${self.pname}-ghc${ghc.ghc.version}-${self.version}-profiling"
                      else if !enableLibraryProfiling && self.enableSharedLibraries then
-                       "haskell-${self.pname}-ghc${ghc.ghcPlain.version}-${self.version}-shared"
+                       "haskell-${self.pname}-ghc${ghc.ghc.version}-${self.version}-shared"
                      else
-                       "haskell-${self.pname}-ghc${ghc.ghcPlain.version}-${self.version}"
+                       "haskell-${self.pname}-ghc${ghc.ghc.version}-${self.version}"
                    else
                      "${self.pname}-${self.version}";
 
@@ -135,9 +135,6 @@ assert !enableStaticLibraries -> versionOlder "7.7" ghc.version;
 
             isLibrary = ! self.isExecutable;
             isExecutable = false;
-            # wrap executables with GHC environment variables
-            # that seems useful when using ghc-paths, which is specially patched for Nix
-            wrapExecutables = false;
 
             # ignore version restrictions on the build inputs that the cabal file might specify
             jailbreak = false;
@@ -185,9 +182,6 @@ assert !enableStaticLibraries -> versionOlder "7.7" ghc.version;
             configurePhase = ''
               eval "$preConfigure"
 
-              # Trigger the creation of an unique package-db for the current build
-              export NIX_GHC_PKG_DIR_OVERRIDE="$(mktemp -d --dry-run --tmpdir=$TMPDIR)"
-
               ${optionalString self.jailbreak "${jailbreakCabal}/bin/jailbreak-cabal ${self.pname}.cabal"}
 
               for i in Setup.hs Setup.lhs ${defaultSetupHs}; do
@@ -196,7 +190,7 @@ assert !enableStaticLibraries -> versionOlder "7.7" ghc.version;
               ghc --make -o Setup -odir $TMPDIR $i
 
               for p in $extraBuildInputs $propagatedNativeBuildInputs; do
-                if [ -d "$p/lib/ghc-${ghc.ghcPlain.version}/package.conf.d" ]; then
+                if [ -d "$p/lib/ghc-${ghc.ghc.version}/package.conf.d" ]; then
                   # Haskell packages don't need any extra configuration.
                   continue;
                 fi
@@ -211,7 +205,7 @@ assert !enableStaticLibraries -> versionOlder "7.7" ghc.version;
               done
 
               ${optionalString (self.enableSharedExecutables && self.stdenv.isLinux) ''
-                configureFlags+=" --ghc-option=-optl=-Wl,-rpath=$out/lib/${ghc.ghcPlain.name}/${self.pname}-${self.version}"
+                configureFlags+=" --ghc-option=-optl=-Wl,-rpath=$out/lib/${ghc.ghc.name}/${self.pname}-${self.version}"
               ''}
               ${optionalString (self.enableSharedExecutables && self.stdenv.isDarwin) ''
                 configureFlags+=" --ghc-option=-optl=-Wl,-headerpad_max_install_names"
@@ -240,7 +234,8 @@ assert !enableStaticLibraries -> versionOlder "7.7" ghc.version;
 
               ./Setup build ${self.buildTarget}
 
-              test -n "$noHaddock" || GHC_PACKAGE_PATH="$NIX_GHC_PKG_DIR_OVERRIDE": ./Setup haddock --html --hoogle \
+              export GHC_PACKAGE_PATH=$(${ghc.GHCPackages})
+              test -n "$noHaddock" || ./Setup haddock --html --hoogle \
                   ${optionalString self.hyperlinkSource "--hyperlink-source"}
 
               eval "$postBuild"
@@ -264,12 +259,11 @@ assert !enableStaticLibraries -> versionOlder "7.7" ghc.version;
 
               mkdir -p $out/bin # necessary to get it added to PATH
 
-              local confDir=$out/lib/ghc-${ghc.ghcPlain.version}/package.conf.d
-              local installedPkgConf=$confDir/${self.fname}.installedconf #TODO: remove, only kept for compatibility
+              local confDir=$out/lib/ghc-${ghc.ghc.version}/package.conf.d
+              local installedPkgConf=$confDir/${self.fname}.installedconf
               local pkgConf=$confDir/${self.fname}.conf
               mkdir -p $confDir
               ./Setup register --gen-pkg-config=$pkgConf
-              #TODO: remove the if case, only kept for compatibility
               if test -f $pkgConf; then
                 echo '[]' > $installedPkgConf
                 GHC_PACKAGE_PATH=$installedPkgConf ghc-pkg --global register $pkgConf --force
@@ -282,21 +276,10 @@ assert !enableStaticLibraries -> versionOlder "7.7" ghc.version;
               ${optionalString (self.enableSharedExecutables && self.isExecutable && self.stdenv.isDarwin) ''
                 for exe in "$out/bin/"* ; do
                   install_name_tool -add_rpath \
-                    $out/lib/${ghc.ghcPlain.name}/${self.pname}-${self.version} $exe
+                    $out/lib/${ghc.ghc.name}/${self.pname}-${self.version} $exe
                 done
               ''}
 
-              ${optionalString self.wrapExecutables ''
-                if [ -d "$out/bin" ]; then
-                  for exe in `ls $out/bin`; do
-                      mv $out/bin/$exe $out/bin/.$exe-wrapped
-                      cp ${ghc}/nix-build-helpers/haskell/mkGHCWrapperContent.txt $out/bin/$exe
-                      sed -i 's@__NIX_GHC_HASKELL_WRAPPER_TARGET__@'$out/bin/.$exe-wrapped'@' $out/bin/$exe
-                      chmod +x $out/bin/$exe
-                  done
-                fi
-              ''}
-
               eval "$postInstall"
             '';
 
diff --git a/pkgs/build-support/cabal/ghc.nix b/pkgs/build-support/cabal/ghc.nix
new file mode 100644
index 000000000000..cb59c531a685
--- /dev/null
+++ b/pkgs/build-support/cabal/ghc.nix
@@ -0,0 +1,127 @@
+{self, haskellCompiler, lib, coreutils, gnugrep, defaultSetupHs, jailbreakCabal, optional, optionalString}:
+let
+  ghc = haskellCompiler;
+in
+{
+
+  # compiles Setup and configures
+  configurePhase = ''
+    eval "$preConfigure"
+
+    # Trigger the creation of an unique package-db for the current build
+    export NIX_GHC_PKG_DIR_OVERRIDE="$(mktemp -d --dry-run --tmpdir=$TMPDIR)"
+
+    ${optionalString self.jailbreak "${jailbreakCabal}/bin/jailbreak-cabal ${self.pname}.cabal"}
+
+    for i in Setup.hs Setup.lhs ${defaultSetupHs}; do
+      test -f $i && break
+    done
+    ghc --make -o Setup -odir $TMPDIR $i
+
+    for p in $extraBuildInputs $propagatedNativeBuildInputs; do
+      if [ -d "$p/lib/ghc-${ghc.ghcPlain.version}/package.conf.d" ]; then
+        # Haskell packages don't need any extra configuration.
+        continue;
+      fi
+      if [ -d "$p/include" ]; then
+        extraConfigureFlags+=" --extra-include-dirs=$p/include"
+      fi
+      for d in lib{,64}; do
+        if [ -d "$p/$d" ]; then
+          extraConfigureFlags+=" --extra-lib-dirs=$p/$d"
+        fi
+      done
+    done
+
+    ${optionalString (self.enableSharedExecutables && self.stdenv.isLinux) ''
+      configureFlags+=" --ghc-option=-optl=-Wl,-rpath=$out/lib/${ghc.ghcPlain.name}/${self.pname}-${self.version}"
+    ''}
+    ${optionalString (self.enableSharedExecutables && self.stdenv.isDarwin) ''
+      configureFlags+=" --ghc-option=-optl=-Wl,-headerpad_max_install_names"
+    ''}
+    ${optionalString (lib.versionOlder "7.8" ghc.version) ''
+      configureFlags+=" --ghc-option=-j$NIX_BUILD_CORES"
+    ''}
+
+    echo "configure flags: $extraConfigureFlags $configureFlags"
+    ./Setup configure --verbose --prefix="$out" --libdir='$prefix/lib/$compiler' \
+      --libsubdir='$pkgid' $extraConfigureFlags $configureFlags 2>&1 \
+    ${optionalString self.strictConfigurePhase ''
+      | ${coreutils}/bin/tee "$NIX_BUILD_TOP/cabal-configure.log"
+      if ${gnugrep}/bin/egrep -q '^Warning:.*depends on multiple versions' "$NIX_BUILD_TOP/cabal-configure.log"; then
+        echo >&2 "*** abort because of serious configure-time warning from Cabal"
+        exit 1
+      fi
+    ''}
+
+    eval "$postConfigure"
+  '';
+
+  # builds via Cabal
+  buildPhase = ''
+    eval "$preBuild"
+
+    ./Setup build ${self.buildTarget}
+
+    test -n "$noHaddock" || GHC_PACKAGE_PATH="$NIX_GHC_PKG_DIR_OVERRIDE": ./Setup haddock --html --hoogle \
+        ${optionalString self.hyperlinkSource "--hyperlink-source"}
+
+    eval "$postBuild"
+  '';
+
+  checkPhase = optional self.doCheck ''
+    eval "$preCheck"
+
+    # export GHC_PACKAGE_PATH as it seems to be needed by doctest
+    GHC_PACKAGE_PATH="$NIX_GHC_PKG_DIR_OVERRIDE": ./Setup test ${self.testTarget}
+
+    eval "$postCheck"
+  '';
+
+  # installs via Cabal; creates a registration file for nix-support
+  # so that the package can be used in other Haskell-builds; also
+  # adds all propagated build inputs to the user environment packages
+  installPhase = ''
+    eval "$preInstall"
+
+    ./Setup copy
+
+    mkdir -p $out/bin # necessary to get it added to PATH
+
+    local confDir=$out/lib/ghc-${ghc.ghcPlain.version}/package.conf.d
+    local installedPkgConf=$confDir/${self.fname}.installedconf #TODO: remove, only kept for compatibility
+    local pkgConf=$confDir/${self.fname}.conf
+    mkdir -p $confDir
+    ./Setup register --gen-pkg-config=$pkgConf
+    #TODO: remove the if case, only kept for compatibility
+    if test -f $pkgConf; then
+      echo '[]' > $installedPkgConf
+      GHC_PACKAGE_PATH=$installedPkgConf ghc-pkg --global register $pkgConf --force
+    fi
+
+    if test -f $out/nix-support/propagated-native-build-inputs; then
+      ln -s $out/nix-support/propagated-native-build-inputs $out/nix-support/propagated-user-env-packages
+    fi
+
+    ${optionalString (self.enableSharedExecutables && self.isExecutable && self.stdenv.isDarwin) ''
+      for exe in "$out/bin/"* ; do
+        install_name_tool -add_rpath \
+          $out/lib/${ghc.ghcPlain.name}/${self.pname}-${self.version} $exe
+      done
+    ''}
+
+    ${optionalString self.wrapExecutables ''
+      if [ -d "$out/bin" ]; then
+        for exe in `ls $out/bin`; do
+            mv $out/bin/$exe $out/bin/.$exe-wrapped
+            cp ${ghc}/nix-build-helpers/haskell/mkGHCWrapperContent.txt $out/bin/$exe
+            sed -i 's@__NIX_GHC_HASKELL_WRAPPER_TARGET__@'$out/bin/.$exe-wrapped'@' $out/bin/$exe
+            chmod +x $out/bin/$exe
+        done
+      fi
+    ''}
+
+    eval "$postInstall"
+  '';
+
+}
diff --git a/pkgs/development/compilers/ghc/7.8.3-nixEnvVar.patch b/pkgs/development/compilers/ghc/7.8.3-nixEnvVar.patch
deleted file mode 100644
index d89769fcd01e..000000000000
--- a/pkgs/development/compilers/ghc/7.8.3-nixEnvVar.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff -uprN a/compiler/main/Packages.lhs b/compiler/main/Packages.lhs
---- a/compiler/main/Packages.lhs
-+++ b/compiler/main/Packages.lhs
-@@ -207,7 +207,12 @@ readPackageConfigs dflags = do
-   liftM concat $ mapM (readPackageConfig dflags) confs
- 
- resolvePackageConfig :: DynFlags -> PkgConfRef -> IO (Maybe FilePath)
--resolvePackageConfig dflags GlobalPkgConf = return $ Just (systemPackageConfig dflags)
-+resolvePackageConfig dflags GlobalPkgConf = do
-+  e_nix_pkg_path <- tryIO (getEnv "NIX_GHC_PACKAGE_PATH")
-+  let nix_pkg_path = case e_nix_pkg_path of
-+        Left _ -> Just (systemPackageConfig dflags)
-+        Right path -> Just path
-+  return nix_pkg_path
- resolvePackageConfig _ UserPkgConf = handleIO (\_ -> return Nothing) $ do
-   appdir <- getAppUserDataDirectory "ghc"
-   let dir = appdir </> (TARGET_ARCH ++ '-':TARGET_OS ++ '-':cProjectVersion)
-diff -uprN a/utils/ghc-pkg/ghc-pkg.wrapper b/utils/ghc-pkg/ghc-pkg.wrapper
---- a/utils/ghc-pkg/ghc-pkg.wrapper
-+++ b/utils/ghc-pkg/ghc-pkg.wrapper
-@@ -1,5 +1,10 @@
- #!/bin/sh
- 
--PKGCONF="$topdir/package.conf.d"
-+if [ -z $NIX_GHC_PACKAGE_PATH ]; then
-+  PKGCONF="$topdir/package.conf.d"
-+else
-+  PKGCONF="$NIX_GHC_PACKAGE_PATH"
-+fi
-+
- exec "$executablename" --global-package-db "$PKGCONF" ${1+"$@"}
- 
diff --git a/pkgs/development/compilers/ghc/7.8.3.nix b/pkgs/development/compilers/ghc/7.8.3.nix
index 2be8414cb28c..dbcba36fa8ff 100644
--- a/pkgs/development/compilers/ghc/7.8.3.nix
+++ b/pkgs/development/compilers/ghc/7.8.3.nix
@@ -11,8 +11,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ghc perl gmp ncurses ];
 
-  patches = [ ./7.8.3-nixEnvVar.patch ];
-
   enableParallelBuilding = true;
 
   buildMK = ''
diff --git a/pkgs/development/compilers/ghc/with-packages-new.nix b/pkgs/development/compilers/ghc/with-packages-new.nix
new file mode 100644
index 000000000000..c6590a7785ed
--- /dev/null
+++ b/pkgs/development/compilers/ghc/with-packages-new.nix
@@ -0,0 +1,221 @@
+{ stdenv, haskellCompiler, packages, buildEnv, makeWrapper, ignoreCollisions ? false, mkHtags ? false, mkHscope ? false,
+  mkHoogledb ? false }:
+let
+  ghc = haskellCompiler;
+in
+
+# This is a wrapper that packs a GHC together with a collection of packages.
+
+# This wrapper works only with GHC 6.12 or later.
+assert stdenv.lib.versionOlder "6.12" ghc.version;
+
+# It's probably a good idea to include the library "ghc-paths" in the
+# compiler environment, because we have a specially patched version of
+# that package in Nix that honors these environment variables
+#
+#   NIX_GHC
+#   NIX_GHCPKG
+#   NIX_GHC_DOCDIR
+#   NIX_GHC_LIBDIR
+#
+# instead of hard-coding the paths. The wrapper sets these variables
+# appropriately to configure ghc-paths to point back to the wrapper
+# instead of to the pristine GHC package, which doesn't know any of the
+# additional libraries.
+#
+#
+# A good way to import the environment set by the wrapper below into
+# your shell is to add the following snippet to your ~/.bashrc:
+#
+#   if [ -e /etc/profile.d/ghc-env.sh ]; then
+#     source /etc/profile.d/ghc-env.sh
+#   fi
+#
+# Some shell environments pick up the script automatically, though.
+# 
+# You can also directly execute a command within the environment of the
+# wrapper by:
+#
+# nix-ghc-env-exec your_command_foo
+#
+#
+# And, there is a script to wrap a command within the environment. The
+# script is mainly intended to be used in other nix expressions.
+# The script is actually makeWrapper with pre-set environment variables.
+# So it can be used like makeWrapper. It is found at:
+#
+# $out/nix-build-helpers/nix-ghc-env-wrapper
+#
+
+let
+  ghc761OrLater    = stdenv.lib.versionOlder "7.6.1" ghc.version;
+  packageDBFlag    = if ghc761OrLater then "--global-package-db" else "--global-conf";
+  libDir           = "$out/lib/ghc-${ghc.version}";
+  docDir           = "$out/share/doc/ghc/html";
+  packageCfgDir    = "${libDir}/package.conf.d";
+  isHaskellPkg     = x: (x ? pname) && (x ? version);
+  wrapperArguments =
+    prefix:
+    splitter:
+    postfix:
+    ''
+    ${prefix}"NIX_GHC_HASKELL_ENVIRONMENT"${splitter}"$out"${postfix}
+    ${prefix}"NIX_GHC"${splitter}"$out/bin/ghc"${postfix}
+    ${prefix}"NIX_GHCPKG"${splitter}"$out/bin/ghc-pkg"${postfix}
+    ${prefix}"NIX_GHC_DOCDIR"${splitter}"${docDir}"${postfix}
+    ${prefix}"NIX_GHC_LIBDIR"${splitter}"${libDir}"${postfix}
+    ${prefix}"NIX_GHC_PACKAGE_PATH"${splitter}"${packageCfgDir}"${postfix}
+    '' + (if !mkHscope then "" else ''
+    ${prefix}"NIX_GHC_HASKELL_HSCOPE"${splitter}"$out/nix-build-helpers/haskell/hscope.db"${postfix}
+    '') + (if !mkHtags then "" else ''
+    ${prefix}"NIX_GHC_HASKELL_HTAGS"${splitter}"$out/nix-build-helpers/haskell/htags.db"${postfix}
+    '') + (if !mkHoogledb then "" else ''
+    ${prefix}"NIX_GHC_HASKELL_HOOGLEDB"${splitter}"$out/nix-build-helpers/haskell/hoogle.db"${postfix}
+    '') + ''
+    '';
+  writeTextFile =
+    name: # the full name of the output file
+    text: # content of the file
+    executable: # run chmod +x ?
+    ''
+    mkdir -p "$(dirname "${name}")"
+    cat >> ${name} <<EOF_NIX_HASKELL_CONFIGURATION
+    ${text}
+    EOF_NIX_HASKELL_CONFIGURATION
+    '' + (if !executable then "" else ''
+    chmod +x "${name}"
+    '');
+
+  # create wrapper for GHC; GHC needs a dedicated wrapper which sets the global-package-db by
+  # specifying GHC_PACKAGE_PATH
+  wrapGHC = inputFile: outputFile:
+    writeTextFile outputFile
+      (''
+       #! ${stdenv.shell} -e
+       '' + (wrapperArguments "export " "=" "") + ''
+       if [ ! -z "\$GHC_PACKAGE_PATH" ]; then
+         if [ "${"\\\${GHC_PACKAGE_PATH: -1}"}" == ":" ]; then
+           export GHC_PACKAGE_PATH="\$GHC_PACKAGE_PATH""\$NIX_GHC_PACKAGE_PATH"
+         fi
+       else
+         export GHC_PACKAGE_PATH="\$NIX_GHC_PACKAGE_PATH"
+       fi
+       exec ${inputFile} "\$@"
+       '') true;
+
+in
+buildEnv {
+  name = "ghc-withPackages-${ghc.name}";
+  paths = stdenv.lib.filter isHaskellPkg (stdenv.lib.closePropagation packages) ++ [ghc];
+  inherit ignoreCollisions;
+  postBuild = ''
+    . ${makeWrapper}/nix-support/setup-hook
+
+    #
+    # all binaries will be wrapped; make space in $out/bin for the wrappers
+    #
+    TEMP_BIN_DIR=$(mktemp -d --dry-run --tmpdir=$TMPDIR)
+    if [[ -L "$out/bin" && -d "$out/bin" ]]; then
+      mkdir $TEMP_BIN_DIR
+      for i in `ls $out/bin`; do
+        ln -s $(readlink $out/bin)/$i $TEMP_BIN_DIR
+      done
+      rm -f $out/bin
+    else
+      mv $out/bin $TEMP_BIN_DIR
+    fi
+    mkdir -p $out/bin
+
+
+    #
+    # make sure $out/etc/profile.d is a writable directory, not a link into another package
+    #
+    if [[ -L "$out/etc" && -d "$out/etc" ]]; then
+      TEMP_ETC_DIR=$(mktemp -d --tmpdir=$TMPDIR)
+      for i in `ls $out/etc`; do
+        ln -s $(readlink $out/etc)/$i $TEMP_ETC_DIR
+      done
+      rm -f $out/etc
+      mv $TEMP_ETC_DIR $out/etc
+    fi
+
+    if [[ -L "$out/etc/profile.d" && -d "$out/etc/profile.d" ]]; then
+      TEMP_PROFILE_DIR=$(mktemp -d --tmpdir=$TMPDIR)
+      for i in `ls $out/etc/profile.d`; do
+        ln -s $(readlink $out/etc/profile.d)/$i $TEMP_PROFILE_DIR
+      done
+      rm -f $out/etc/profile.d
+      mv $TEMP_PROFILE_DIR $out/etc/profile.d
+    fi
+
+    #
+    # generate helper functions for using the wrapped GHC
+    #
+    '' + (writeTextFile "$out/etc/profile.d/ghc-env.sh" (wrapperArguments "export " "=" "") false) + ''
+    '' + (writeTextFile "$out/bin/nix-ghc-env-exec" (''
+                                                     #! $SHELL -e
+                                                     '' + (wrapperArguments "export " "=" "") + ''
+                                                     exec "\$@"
+                                                     '') true) + ''
+    '' + (writeTextFile "$out/nix-build-helpers/nix-ghc-env-wrapper" (''
+                                                     #! $SHELL -e
+                                                     . ${makeWrapper}/nix-support/setup-hook
+                                                     makeWrapper "\$@" \
+                                                     '' + (wrapperArguments "--set " " " " \\") + ''
+                                                     '') true) + ''
+
+
+    #
+    # special treatment for binaries in GHC package
+    #
+    # wrap "ghc" with dedicated wrapper that sets GHC_PACKAGE_PATH
+    for prg in ghc ghci ghc-${ghc.version} ghci-${ghc.version}; do
+      rm "$TEMP_BIN_DIR/$prg"
+    done
+    '' + (wrapGHC "${ghc}/bin/ghc" "$out/bin/ghc") + ''
+    '' + (wrapGHC "${ghc}/bin/ghci" "$out/bin/ghci") + ''
+    '' + (wrapGHC "${ghc}/bin/ghc-${ghc.version}" "$out/bin/ghc-${ghc.version}") + ''
+    '' + (wrapGHC "${ghc}/bin/ghci-${ghc.version}" "$out/bin/ghci-${ghc.version}") + ''
+
+    for prg in runghc runhaskell; do
+      rm "$TEMP_BIN_DIR/$prg"
+      $out/nix-build-helpers/nix-ghc-env-wrapper ${ghc}/bin/$prg $out/bin/$prg \
+        --add-flags "-f $out/bin/ghc"
+    done
+
+    # ghc-pkg is a wrapper itself, which only adds the global-package-db;
+    # to avoid patching the wrapper, and to also avoid nested wrapping at the same time,
+    # the wrapper creation targets the unwrapped ghc-pkg
+    for prg in ghc-pkg ghc-pkg-${ghc.version}; do
+      rm "$TEMP_BIN_DIR/$prg"
+      $out/nix-build-helpers/nix-ghc-env-wrapper ${ghc}/lib/ghc-${ghc.version}/bin/ghc-pkg $out/bin/$prg \
+        --add-flags "--global-package-db \"\$NIX_GHC_PACKAGE_PATH\""
+    done
+
+    #
+    # wrap all binaries provided by the library packages, that is all packages except GHC
+    #
+    for prg in `ls "$TEMP_BIN_DIR"`; do
+      TARGET=$(readlink -f "$TEMP_BIN_DIR/$prg")
+      rm "$TEMP_BIN_DIR/$prg"
+      $out/nix-build-helpers/nix-ghc-env-wrapper $TARGET $out/bin/$prg
+    done
+
+
+    #
+    # generate databases that contain information about the GHC and the library packages.
+    #
+    # HACK: make sure package.cache is writable
+    if [ ! -h $out/lib ] && [ ! -h $out/lib/ghc-${ghc.version} ] && \
+       [ ! -h $out/lib/ghc-${ghc.version}/package.conf.d ]; then
+      if [ -e $out/lib/ghc-${ghc.version}/package.conf.d/package.cache ] && \
+         [ -h $out/lib/ghc-${ghc.version}/package.conf.d/package.cache ]; then
+        rm $out/lib/ghc-${ghc.version}/package.conf.d/package.cache
+      fi
+      $out/bin/ghc-pkg --package-db=$out/lib/ghc-${ghc.version}/package.conf.d recache
+    fi
+
+    # TODO: generate ctag, cscope and hoogle databases
+    # https://gist.github.com/4z3/5c8507b84efaba648a6d
+  '';
+}
diff --git a/pkgs/development/compilers/ghc/with-packages.nix b/pkgs/development/compilers/ghc/with-packages.nix
index 3795af65e6d9..9909c49e1435 100644
--- a/pkgs/development/compilers/ghc/with-packages.nix
+++ b/pkgs/development/compilers/ghc/with-packages.nix
@@ -1,7 +1,4 @@
-{ stdenv, ghc, packages, buildEnv, makeWrapper, ignoreCollisions ? false, mkHtags ? false, mkHscope ? false,
-  mkHoogledb ? false }:
-
-# This is a wrapper that packs a GHC together with a collection of packages.
+{ stdenv, ghc, packages, buildEnv, makeWrapper, ignoreCollisions ? false }:
 
 # This wrapper works only with GHC 6.12 or later.
 assert stdenv.lib.versionOlder "6.12" ghc.version;
@@ -20,70 +17,22 @@ assert stdenv.lib.versionOlder "6.12" ghc.version;
 # instead of to the pristine GHC package, which doesn't know any of the
 # additional libraries.
 #
-#
 # A good way to import the environment set by the wrapper below into
 # your shell is to add the following snippet to your ~/.bashrc:
 #
-#   if [ -e /etc/profile.d/ghc-env.sh ]; then
-#     source /etc/profile.d/ghc-env.sh
+#   if [ -e ~/.nix-profile/bin/ghc ]; then
+#     eval $(grep export ~/.nix-profile/bin/ghc)
 #   fi
-#
-# Some shell environments pick up the script automatically, though.
-# 
-# You can also directly execute a command within the environment of the
-# wrapper by:
-#
-# nix-ghc-env-exec your_command_foo
-#
-#
-# And, there is a script to wrap a command within the environment. The
-# script is mainly intended to be used in other nix expressions.
-# The script is actually makeWrapper with pre-set environment variables.
-# So it can be used like makeWrapper. It is found at:
-#
-# $out/nix-build-helpers/nix-ghc-env-wrapper
-#
 
 let
-  ghc761OrLater    = stdenv.lib.versionOlder "7.6.1" ghc.version;
-  packageDBFlag    = if ghc761OrLater then "--global-package-db" else "--global-conf";
-  libDir           = "$out/lib/ghc-${ghc.version}";
-  docDir           = "$out/share/doc/ghc/html";
-  packageCfgDir    = "${libDir}/package.conf.d";
-  isHaskellPkg     = x: (x ? pname) && (x ? version);
-  wrapperArguments =
-    prefix:
-    splitter:
-    postfix:
-    ''
-    ${prefix}"NIX_HASKELL_ENVIRONMENT"${splitter}"$out"${postfix}
-    ${prefix}"NIX_GHC"${splitter}"$out/bin/ghc"${postfix}
-    ${prefix}"NIX_GHCPKG"${splitter}"$out/bin/ghc-pkg"${postfix}
-    ${prefix}"NIX_GHC_DOCDIR"${splitter}"${docDir}"${postfix}
-    ${prefix}"NIX_GHC_LIBDIR"${splitter}"${libDir}"${postfix}
-    ${prefix}"NIX_GHC_PACKAGE_PATH"${splitter}"${packageCfgDir}"${postfix}
-    '' + (if !mkHscope then "" else ''
-    ${prefix}"NIX_HASKELL_HSCOPE"${splitter}"$out/nix-build-helpers/haskell/hscope.db"${postfix}
-    '') + (if !mkHtags then "" else ''
-    ${prefix}"NIX_HASKELL_HTAGS"${splitter}"$out/nix-build-helpers/haskell/htags.db"${postfix}
-    '') + (if !mkHoogledb then "" else ''
-    ${prefix}"NIX_HASKELL_HOOGLEDB"${splitter}"$out/nix-build-helpers/haskell/hoogle.db"${postfix}
-    '') + ''
-    '';
-  writeTextFile =
-    name: # the full name of the output file
-    text: # content of the file
-    executable: # run chmod +x ?
-    ''
-    mkdir -p "$(dirname "${name}")"
-    cat >> ${name} <<EOF_NIX_HASKELL_CONFIGURATION
-    ${text}
-    EOF_NIX_HASKELL_CONFIGURATION
-    '' + (if !executable then "" else ''
-    chmod +x "${name}"
-    '');
-
+  ghc761OrLater = stdenv.lib.versionOlder "7.6.1" ghc.version;
+  packageDBFlag = if ghc761OrLater then "--global-package-db" else "--global-conf";
+  libDir        = "$out/lib/ghc-${ghc.version}";
+  docDir        = "$out/share/doc/ghc/html";
+  packageCfgDir = "${libDir}/package.conf.d";
+  isHaskellPkg  = x: (x ? pname) && (x ? version);
 in
+if packages == [] then ghc else
 buildEnv {
   name = "haskell-env-${ghc.name}";
   paths = stdenv.lib.filter isHaskellPkg (stdenv.lib.closePropagation packages) ++ [ghc];
@@ -91,84 +40,31 @@ buildEnv {
   postBuild = ''
     . ${makeWrapper}/nix-support/setup-hook
 
-    #
-    # all binaries will be wrapped; make space in $out/bin for the wrappers
-    #
-    TEMP_BIN_DIR=$(mktemp -d --dry-run --tmpdir=$TMPDIR)
-    if [[ -L "$out/bin" && -d "$out/bin" ]]; then
-      mkdir $TEMP_BIN_DIR
-      for i in `ls $out/bin`; do
-        ln -s $(readlink $out/bin)/$i $TEMP_BIN_DIR
-      done
-      rm -f $out/bin
-    else
-      mv $out/bin $TEMP_BIN_DIR
-    fi
-    mkdir -p $out/bin
-
-
-    #
-    # generate helper functions for using the wrapped GHC
-    #
-    '' + (writeTextFile "$out/etc/profile.d/ghc-env.sh" (wrapperArguments "export " "=" "") false) + ''
-    '' + (writeTextFile "$out/bin/nix-ghc-env-exec" (''
-                                                     #! $SHELL -e
-                                                     '' + (wrapperArguments "export " "=" "") + ''
-                                                     exec "\$@"
-                                                     '') true) + ''
-    '' + (writeTextFile "$out/nix-build-helpers/nix-ghc-env-wrapper" (''
-                                                     #! $SHELL -e
-                                                     . ${makeWrapper}/nix-support/setup-hook
-                                                     echo "\$@"
-                                                     makeWrapper "\$@" \
-                                                     '' + (wrapperArguments "--set " " " " \\") + ''
-                                                     '') true) + ''
-
-
-    #
-    # special treatment for binaries in GHC package
-    #
     for prg in ghc ghci ghc-${ghc.version} ghci-${ghc.version}; do
-      rm "$TEMP_BIN_DIR/$prg"
-      $out/nix-build-helpers/nix-ghc-env-wrapper "${ghc}/bin/$prg" "$out/bin/$prg" \
-        --add-flags "-B$out/lib/ghc-${ghc.version}"
+      rm -f $out/bin/$prg
+      makeWrapper ${ghc}/bin/$prg $out/bin/$prg         \
+        --add-flags '"-B$NIX_GHC_LIBDIR"'               \
+        --set "NIX_GHC"        "$out/bin/ghc"           \
+        --set "NIX_GHCPKG"     "$out/bin/ghc-pkg"       \
+        --set "NIX_GHC_DOCDIR" "${docDir}"              \
+        --set "NIX_GHC_LIBDIR" "${libDir}"
     done
 
     for prg in runghc runhaskell; do
-      rm "$TEMP_BIN_DIR/$prg"
-      $out/nix-build-helpers/nix-ghc-env-wrapper ${ghc}/bin/$prg $out/bin/$prg \
-        --add-flags "-f $out/bin/ghc"
+      rm -f $out/bin/$prg
+      makeWrapper ${ghc}/bin/$prg $out/bin/$prg         \
+        --add-flags "-f $out/bin/ghc"                   \
+        --set "NIX_GHC"        "$out/bin/ghc"           \
+        --set "NIX_GHCPKG"     "$out/bin/ghc-pkg"       \
+        --set "NIX_GHC_DOCDIR" "${docDir}"              \
+        --set "NIX_GHC_LIBDIR" "${libDir}"
     done
 
     for prg in ghc-pkg ghc-pkg-${ghc.version}; do
-      rm "$TEMP_BIN_DIR/$prg"
-      $out/nix-build-helpers/nix-ghc-env-wrapper ${ghc}/bin/$prg $out/bin/$prg
+      rm -f $out/bin/$prg
+      makeWrapper ${ghc}/bin/$prg $out/bin/$prg --add-flags "${packageDBFlag}=${packageCfgDir}"
     done
 
-
-    #
-    # wrap all binaries provided by the library packages, that is all packages except GHC
-    #
-    for prg in `ls "$TEMP_BIN_DIR"`; do
-      TARGET=$(readlink -f "$TEMP_BIN_DIR/$prg")
-      rm "$TEMP_BIN_DIR/$prg"
-      $out/nix-build-helpers/nix-ghc-env-wrapper $TARGET $out/bin/$prg
-    done
-
-
-    #
-    # generate databases that contain information about the GHC and the library packages.
-    #
-    # HACK: make sure package.cache is writable
-    if [ ! -h $out/lib ] && [ ! -h $out/lib/ghc-${ghc.version} ] && \
-       [ ! -h $out/lib/ghc-${ghc.version}/package.conf.d ]; then
-      if [ -e $out/lib/ghc-${ghc.version}/package.conf.d/package.cache ] && \
-         [ -h $out/lib/ghc-${ghc.version}/package.conf.d/package.cache ]; then
-        rm $out/lib/ghc-${ghc.version}/package.conf.d/package.cache
-      fi
-      $out/bin/ghc-pkg recache
-    fi
-
-    # TODO: generate ctag, cscope and hoogle databases
+    $out/bin/ghc-pkg recache
   '';
 }
diff --git a/pkgs/development/compilers/ghc/wrapper-new.nix b/pkgs/development/compilers/ghc/wrapper-new.nix
new file mode 100644
index 000000000000..a74a715016a3
--- /dev/null
+++ b/pkgs/development/compilers/ghc/wrapper-new.nix
@@ -0,0 +1,195 @@
+{ stdenv, haskellCompiler, makeWrapper, coreutils, writeScript }:
+let
+  ghcPlain = haskellCompiler;
+in
+let
+  #
+  # hook to make GHC aware of the location of the global-package-db installed
+  # and managed by Nix
+  # conceptually, the hook could also be an independent wrapper around "ghc",
+  # but is merged here to avoid the nested wrapping
+  #
+  ghcWrapperHook =
+''if [ ! -z "\$GHC_PACKAGE_PATH" ]; then
+    if [ "${"\\\${GHC_PACKAGE_PATH: -1}"}" == ":" ]; then
+      export GHC_PACKAGE_PATH="\$GHC_PACKAGE_PATH""\$NIX_GHC_PACKAGE_PATH"
+    fi
+  else
+    export GHC_PACKAGE_PATH="\$NIX_GHC_PACKAGE_PATH"
+  fi'';
+
+  #
+  # wrapper for GHC, and executables that use it
+  #
+  # If the wrapper is called when the environment variable NIX_GHC_HASKELL_ENVIRONMENT
+  # is set, then just pass through the call; so it is safe to call the wrapper from
+  # an environment build with ghcWithPackages.
+  # If NIX_GHC_HASKELL_ENVIRONMENT is not set, then build a local Haskell environment.
+  # For that, collect information about all Haskell packages that are in PATH, and
+  # generate a GHC_PKG database that is passed on with the wrapper.
+  # For efficiency reasons, the GHC_PKG database is saved under /tmp/nix-haskell-env...
+  #
+  mkGHCWrapper =
+    ghcWrapper:
+    target: # content of the file
+    output: # the full name of the output file
+    extraArg: # extra arguments to add to the target when wrapped
+    isExecutable:
+    preExecHook:
+      ''
+      mkdir -p "$(dirname "${output}")"
+
+      bn="${"\${out##*/}"}"  #get last dir of store path
+      hash="${"\${bn%%-*}"}"  #get hash of store path
+      CACHEDIR_PREFIX="/tmp/nix-haskell-env-ghc-cache-$hash"
+
+      cat >> ${output} <<EOF_NIX_HASKELL_CONFIGURATION
+      #! ${stdenv.shell}
+      if [ ! -z "\$NIX_GHC_HASKELL_ENVIRONMENT" ]; then
+        exec ${target} "\$@"
+      else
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
+        if [ ! -d "\$CACHEDIR" ]; then
+          ${ghcPlain}/bin/ghc-pkg init \$CACHEDIR
+          ARGS=""
+          IFS=":"
+          PATH="${ghcPlain}/bin:\$PATH"
+          for p in \$PATH; do
+            PkgDir="\$p/../lib/ghc-${ghcPlain.version}/package.conf.d"
+            for i in "\$PkgDir/"*.conf; do
+              test -f \$i && ln -sf \$i \$CACHEDIR
+            done
+          done
+          test -f "${ghcPlain}/lib/ghc-${ghcPlain.version}/package.conf" && \\
+            ln -sf "${ghcPlain}/lib/ghc-${ghcPlain.version}/package.conf" \$CACHEDIR/.
+
+          ${ghcPlain}/bin/ghc-pkg --package-db=\$CACHEDIR recache
+        fi
+        export NIX_GHC=${ghcWrapper}/bin/ghc
+        export NIX_GHCPKG=${ghcWrapper}/bin/ghc-pkg
+        export NIX_GHC_LIBDIR=${ghcWrapper}/lib/ghc-${ghcPlain.version}
+        export NIX_GHC_DOCDIR=${ghcWrapper}/share/doc/ghc/html
+        export NIX_GHC_PACKAGE_PATH=\$CACHEDIR
+        ${preExecHook}
+        exec ${target} ${extraArg} "\$@"
+      fi
+      EOF_NIX_HASKELL_CONFIGURATION
+
+      ${stdenv.lib.optionalString isExecutable "chmod +x ${output}"}
+      '';
+
+  #
+  # The function is kept for compatibility only.
+  # It is not used in NIX though!
+  # It will be removed in the future, eventually.
+  #
+  GHCPackages =
+    let
+      ghc761OrLater = !stdenv.lib.versionOlder ghcPlain.version "7.6.1";
+      packageDBFlag = if ghc761OrLater then "-package-db" else "-package-conf";
+    in
+      writeScript "ghc-packages.sh" ''
+        #! ${stdenv.shell} -e
+        declare -A GHC_PACKAGES_HASH # using bash4 hashs to get uniq paths
+        
+        ARGS=""
+        IFS=":"
+        PATH="${ghcPlain}/bin:$PATH"
+        for p in $PATH; do
+          PkgDir="$p/../lib/ghc-${ghcPlain.version}/package.conf.d"
+          for i in "$PkgDir/"*.installedconf; do
+            test -f $i && ARGS="$ARGS ${packageDBFlag} $i"
+          done
+        done
+        test -f "${ghcPlain}/lib/ghc-${ghcPlain.version}/package.conf" && \
+          ARGS="$ARGS ${packageDBFlag} ${ghcPlain}/lib/ghc-${ghcPlain.version}/package.conf"
+        
+        IFS=" "
+        for arg in $ARGS; do
+          case "$arg" in
+            ${packageDBFlag}) ;;
+            *)
+              CANONICALIZED="$(${coreutils}/bin/readlink -f -- "$arg")"
+              GHC_PACKAGES_HASH["$CANONICALIZED"]= ;;
+          esac
+        done
+        
+        for path in ''${!GHC_PACKAGES_HASH[@]}; do
+          echo -n "$path:"
+        done
+      '';
+in
+let
+  ghc761OrLater = !stdenv.lib.versionOlder ghcPlain.version "7.6.1";
+  packageDBFlag = if ghc761OrLater then "-package-db" else "-package-conf";
+  globalPackageDBFlag = if ghc761OrLater then "-global-package-db" else "-global-conf";
+in
+stdenv.mkDerivation {
+  name = "ghc-${ghcPlain.version}-wrapper";
+
+  buildInputs = [makeWrapper];
+  propagatedBuildInputs = [ghcPlain];
+
+  unpackPhase = "true";
+  installPhase = (''
+    runHook preInstall
+
+    ls -l
+    echo $out
+    mkdir -p $out/bin
+    ls -l
+    for prg in ghc ghci ghc-${ghcPlain.version} ghci-${ghcPlain.version}; do
+    '' + (mkGHCWrapper "$out" "${ghcPlain}/bin/$prg" "$out/bin/$prg" "-B$out/lib/ghc-${ghcPlain.version}" true ghcWrapperHook) + ''
+    done
+    for prg in runghc runhaskell; do
+    '' + (mkGHCWrapper "$out" "${ghcPlain}/bin/$prg" "$out/bin/$prg" "-f $out/bin/ghc" true "") + ''
+    done
+    # ghc-pkg is a wrapper itself, which only adds the global-package-db;
+    # to avoid patching the wrapper, and to also avoid nested wrapping at the same time,
+    # the wrapper creation targets the unwrapped ghc-pkg
+    for prg in ghc-pkg ghc-pkg-${ghcPlain.version}; do
+    '' + (mkGHCWrapper "$out" "${ghcPlain}/lib/ghc-${ghcPlain.version}/bin/ghc-pkg"
+           "$out/bin/$prg" "--global-package-db \"\\\$NIX_GHC_PACKAGE_PATH\"" true "") + ''
+    done
+    for prg in hp2ps hpc hasktags hsc2hs; do
+      test -x ${ghcPlain}/bin/$prg && ln -s ${ghcPlain}/bin/$prg $out/bin/$prg
+    done
+
+    mkdir -p $out/nix-support
+    ln -s $out/nix-support/propagated-build-inputs $out/nix-support/propagated-user-env-packages
+
+    mkdir -p $out/share/doc
+    ln -s ${ghcPlain}/lib $out/lib
+    ln -s ${ghcPlain}/share/doc/ghc $out/share/doc/ghc-${ghcPlain.version}
+
+    #
+    # write a wrapper template that matches the GHC wrapped here;
+    # the primary use is for wrapping executables in cabal.mkDerivation
+    # NOTE: maybe allow to add extra arguments within the wrapper as well?
+    #
+    mkdir -p $out/nix-build-helpers/haskell
+    '' + (mkGHCWrapper "$out" "__NIX_GHC_HASKELL_WRAPPER_TARGET__"
+           "$out/nix-build-helpers/haskell/mkGHCWrapperContent.txt" "" false "") + ''
+
+    runHook postInstall
+  '');
+
+  ghc = ghcPlain; # keep for now for compatibility reasons; maybe delete later
+  inherit ghcPlain GHCPackages;
+  inherit (ghcPlain) meta version;
+
+  # support information for cabal build-support
+  compilerName = "ghc";
+  compilerVersion = ghcPlain.version;
+  compilerCabalBuildScripts = ../../../build-support/cabal/ghc.nix;
+}
diff --git a/pkgs/development/compilers/ghc/wrapper.nix b/pkgs/development/compilers/ghc/wrapper.nix
index 68f22763221a..bcfbd49b98a0 100644
--- a/pkgs/development/compilers/ghc/wrapper.nix
+++ b/pkgs/development/compilers/ghc/wrapper.nix
@@ -1,167 +1,86 @@
-{ stdenv, ghcPlain, makeWrapper, coreutils, writeScript }:
+{ stdenv, ghc, makeWrapper, coreutils, writeScript }:
 
 let
-  #
-  # wrapper for GHC, and executables that use it
-  #
-  # If the wrapper is called when the environment variable NIX_HASKELL_ENVIRONMENT
-  # is set, then just pass through the call; so it is safe to call the wrapper from
-  # an environment build with ghcWithPackages.
-  # If NIX_HASKELL_ENVIRONMENT is not set, then build a local Haskell environment.
-  # For that, collect information about all Haskell packages that are in PATH, and
-  # generate a GHC_PKG database that is passed on with the wrapper.
-  # For efficiency reasons, the GHC_PKG database is saved under /tmp/nix-haskell-env...
-  #
-  mkGHCWrapper =
-    ghcWrapper:
-    target: # content of the file
-    output: # the full name of the output file
-    extraArg: # extra arguments to add to the target when wrapped
-    isExecutable:
-      ''
-      mkdir -p "$(dirname "${output}")"
+  ghc761OrLater = !stdenv.lib.versionOlder ghc.version "7.6.1";
+  packageDBFlag = if ghc761OrLater then "-package-db" else "-package-conf";
 
-      bn="${"\${out##*/}"}"  #get last dir of store path
-      hash="${"\${bn%%-*}"}"  #get hash of store path
-      CACHEDIR_PREFIX="/tmp/nix-haskell-env-ghc-cache-$hash"
+  GHCGetPackages = writeScript "ghc-get-packages.sh" ''
+    #! ${stdenv.shell}
+    # Usage:
+    #  $1: version of GHC
+    #  $2: invocation path of GHC
+    #  $3: prefix
+    version="$1"
+    if test -z "$3"; then
+      prefix="${packageDBFlag} "
+    else
+      prefix="$3"
+    fi
+    PATH="$2:$PATH"
+    IFS=":"
+    for p in $PATH; do
+      PkgDir="$p/../lib/ghc-$version/package.conf.d"
+      for i in "$PkgDir/"*.installedconf; do
+        # output takes place here
+        test -f $i && echo -n " $prefix$i"
+      done
+    done
+    test -f "$2/../lib/ghc-$version/package.conf" && echo -n " $prefix$2/../lib/ghc-$version/package.conf"
+  '';
 
-      cat >> ${output} <<EOF_NIX_HASKELL_CONFIGURATION
-      #! ${stdenv.shell}
-      if [ ! -z "\$NIX_HASKELL_ENVIRONMENT" ]; then
-        exec ${target} "\$@"
-      else
-        if [ ! -z "\$NIX_GHC_PKG_DIR_OVERRIDE" ]; then
-          CACHEDIR=\$NIX_GHC_PKG_DIR_OVERRIDE
-        else
-          CACHEDIR=$CACHEDIR_PREFIX
-          for i in \$NIX_PROFILES; do
-            PROFILE=\$(${coreutils}/bin/readlink -f \$i)  #get store path of profile
-            bn="${"\\\${PROFILE##*/}"}"                   #get last dir of store path
-            hash="${"\\\${bn%%-*}"}"                      #get hash of store path
-            CACHEDIR="\$CACHEDIR\$hash"
-          done
-        fi
-        if [ ! -d "\$CACHEDIR" ]; then
-          ${ghcPlain}/bin/ghc-pkg init \$CACHEDIR
-          ARGS=""
-          IFS=":"
-          PATH="${ghcPlain}/bin:\$PATH"
-          for p in \$PATH; do
-            PkgDir="\$p/../lib/ghc-${ghcPlain.version}/package.conf.d"
-            for i in "\$PkgDir/"*.conf; do
-              test -f \$i && ln -sf \$i \$CACHEDIR
-            done
-          done
-          test -f "${ghcPlain}/lib/ghc-${ghcPlain.version}/package.conf" && \\
-            ln -sf "${ghcPlain}/lib/ghc-${ghcPlain.version}/package.conf" \$CACHEDIR/.
+  GHCPackages = writeScript "ghc-packages.sh" ''
+    #! ${stdenv.shell} -e
+    declare -A GHC_PACKAGES_HASH # using bash4 hashs to get uniq paths
 
-          ${ghcPlain}/bin/ghc-pkg --package-db=\$CACHEDIR recache
-        fi
-        export NIX_GHC=${ghcWrapper}/bin/ghc
-        export NIX_GHCPKG=${ghcWrapper}/bin/ghc-pkg
-        export NIX_GHC_LIBDIR=${ghcWrapper}/lib/ghc-${ghcPlain.version}
-        export NIX_GHC_DOCDIR=${ghcWrapper}/share/doc/ghc/html
-        export NIX_GHC_PACKAGE_PATH=\$CACHEDIR
-        exec ${target} ${extraArg} "\$@"
-      fi
-      EOF_NIX_HASKELL_CONFIGURATION
+    for arg in $(${GHCGetPackages} ${ghc.version} "$(dirname $0)"); do
+      case "$arg" in
+        ${packageDBFlag}) ;;
+        *)
+          CANONICALIZED="$(${coreutils}/bin/readlink -f -- "$arg")"
+          GHC_PACKAGES_HASH["$CANONICALIZED"]= ;;
+      esac
+    done
 
-      ${stdenv.lib.optionalString isExecutable "chmod +x ${output}"}
-      '';
+    for path in ''${!GHC_PACKAGES_HASH[@]}; do
+      echo -n "$path:"
+    done
+  '';
 
-  #
-  # The function is kept for compatibility only.
-  # It is not used in NIX though!
-  # It will be removed in the future, eventually.
-  #
-  GHCPackages =
-    let
-      ghc761OrLater = !stdenv.lib.versionOlder ghcPlain.version "7.6.1";
-      packageDBFlag = if ghc761OrLater then "-package-db" else "-package-conf";
-    in
-      writeScript "ghc-packages.sh" ''
-        #! ${stdenv.shell} -e
-        declare -A GHC_PACKAGES_HASH # using bash4 hashs to get uniq paths
-        
-        ARGS=""
-        IFS=":"
-        PATH="${ghcPlain}/bin:$PATH"
-        for p in $PATH; do
-          PkgDir="$p/../lib/ghc-${ghcPlain.version}/package.conf.d"
-          for i in "$PkgDir/"*.installedconf; do
-            test -f $i && ARGS="$ARGS ${packageDBFlag} $i"
-          done
-        done
-        test -f "${ghcPlain}/lib/ghc-${ghcPlain.version}/package.conf" && \
-          ARGS="$ARGS ${packageDBFlag} ${ghcPlain}/lib/ghc-${ghcPlain.version}/package.conf"
-        
-        IFS=" "
-        for arg in $ARGS; do
-          case "$arg" in
-            ${packageDBFlag}) ;;
-            *)
-              CANONICALIZED="$(${coreutils}/bin/readlink -f -- "$arg")"
-              GHC_PACKAGES_HASH["$CANONICALIZED"]= ;;
-          esac
-        done
-        
-        for path in ''${!GHC_PACKAGES_HASH[@]}; do
-          echo -n "$path:"
-        done
-      '';
-in
-let
-  ghc761OrLater = !stdenv.lib.versionOlder ghcPlain.version "7.6.1";
-  packageDBFlag = if ghc761OrLater then "-package-db" else "-package-conf";
-  globalPackageDBFlag = if ghc761OrLater then "-global-package-db" else "-global-conf";
 in
 stdenv.mkDerivation {
-  name = "ghc-${ghcPlain.version}-wrapper";
+  name = "ghc-${ghc.version}-wrapper";
 
   buildInputs = [makeWrapper];
-  propagatedBuildInputs = [ghcPlain];
+  propagatedBuildInputs = [ghc];
 
   unpackPhase = "true";
-  installPhase = (''
+  installPhase = ''
     runHook preInstall
 
-    ls -l
-    echo $out
     mkdir -p $out/bin
-    ls -l
-    for prg in ghc ghci ghc-${ghcPlain.version} ghci-${ghcPlain.version}; do
-    '' + (mkGHCWrapper "$out" "${ghcPlain}/bin/$prg" "$out/bin/$prg" "-B$out/lib/ghc-${ghcPlain.version}" true) + ''
+    for prg in ghc ghci ghc-${ghc.version} ghci-${ghc.version}; do
+      makeWrapper $ghc/bin/$prg $out/bin/$prg --add-flags "\$(${GHCGetPackages} ${ghc.version} \"\$(dirname \$0)\")"
     done
     for prg in runghc runhaskell; do
-    '' + (mkGHCWrapper "$out" "${ghcPlain}/bin/$prg" "$out/bin/$prg" "-f $out/bin/ghc" true) + ''
+      makeWrapper $ghc/bin/$prg $out/bin/$prg --add-flags "\$(${GHCGetPackages} ${ghc.version} \"\$(dirname \$0)\" \" ${packageDBFlag} --ghc-arg=\")"
     done
-    for prg in ghc-pkg ghc-pkg-${ghcPlain.version}; do
-    '' + (mkGHCWrapper "$out" "${ghcPlain}/bin/$prg" "$out/bin/$prg" "" true) + ''
+    for prg in ghc-pkg ghc-pkg-${ghc.version}; do
+      makeWrapper $ghc/bin/$prg $out/bin/$prg --add-flags "\$(${GHCGetPackages} ${ghc.version} \"\$(dirname \$0)\" -${packageDBFlag}=)"
     done
     for prg in hp2ps hpc hasktags hsc2hs; do
-      test -x ${ghcPlain}/bin/$prg && ln -s ${ghcPlain}/bin/$prg $out/bin/$prg
+      test -x $ghc/bin/$prg && ln -s $ghc/bin/$prg $out/bin/$prg
     done
 
     mkdir -p $out/nix-support
     ln -s $out/nix-support/propagated-build-inputs $out/nix-support/propagated-user-env-packages
 
     mkdir -p $out/share/doc
-    ln -s ${ghcPlain}/lib $out/lib
-    ln -s ${ghcPlain}/share/doc/ghc $out/share/doc/ghc-${ghcPlain.version}
-
-    #
-    # write a wrapper template that matches the GHC wrapped here;
-    # the primary use is for wrapping executables in cabal.mkDerivation
-    # NOTE: maybe allow to add extra arguments within the wrapper as well?
-    #
-    mkdir -p $out/nix-build-helpers/haskell
-    '' + (mkGHCWrapper "$out" "__NIX_GHC_HASKELL_WRAPPER_TARGET__"
-           "$out/nix-build-helpers/haskell/mkGHCWrapperContent.txt" "" false) + ''
+    ln -s $ghc/lib $out/lib
+    ln -s $ghc/share/doc/ghc $out/share/doc/ghc-${ghc.version}
 
     runHook postInstall
-  '');
+  '';
 
-  ghc = ghcPlain; # keep for now for compatibility reasons; maybe delete later
-  inherit ghcPlain GHCPackages;
-  inherit (ghcPlain) meta version;
+  inherit ghc GHCGetPackages GHCPackages;
+  inherit (ghc) meta version;
 }
diff --git a/pkgs/top-level/haskell-defaults.nix b/pkgs/top-level/haskell-defaults.nix
index 9a064212a40e..ef5f311d1db0 100644
--- a/pkgs/top-level/haskell-defaults.nix
+++ b/pkgs/top-level/haskell-defaults.nix
@@ -143,20 +143,26 @@
 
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
@@ -226,6 +232,9 @@
     packages { ghcPath = ../development/compilers/ghc/7.8.3.nix;
                ghcBinary = ghc742Binary;
                prefFun = ghc783Prefs;
+               cabalPackage = import ../build-support/cabal/default-new.nix;
+               haskellCompilerWrapperPackage = import ../development/compilers/ghc/wrapper-new.nix;
+               haskellCompilerWithPackagesPackage = import ../development/compilers/ghc/with-packages-new.nix;
              };
 
   packages_ghc763 =
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index d547364c26df..8388fdda145c 100644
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
 
@@ -57,6 +58,10 @@
 
 self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
+# Filter attributes of packages that are enabled for a particular compiler.
+# When a package is not enabled, the value of the attribute is null.
+# TODO: pkgs.stdenv.lib.filterAttrs (n: v: !(isNull v))
+
 # Indentation deliberately broken at this point to keep the bulk
 # of this file at a low indentation level.
 
@@ -70,31 +75,35 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
   # Nix. Because the wrapper is so much more useful than the plain GHC, we
   # call the plain GHC ghcPlain and the wrapped GHC simply ghc.
 
-  ghcPlain = pkgs.lowPrio ghc; # Note that "ghc" is not "self.ghc" and
+  ${haskellCompilerBinaryName + "Plain"} = pkgs.lowPrio haskellCompiler; # Note that "ghc" is not "self.ghc" and
                                # refers to the function argument at the
                                # top of this file.
 
-  ghc = callPackage ../development/compilers/ghc/wrapper.nix {
-    ghcPlain = ghc; # ghc refers to ghcPlain
+  ${haskellCompilerBinaryName} = callPackage haskellCompilerWrapperPackage {
+    haskellCompiler = haskellCompiler; # ghc refers to ghcPlain
   };
 
+  # define the Haskell compiler to use for building packages
+  #haskellCompiler = self.${haskellCompilerBinaryName};
+  haskellCompiler = self.ghc;
+
   # An experimental wrapper around ghcPlain that does not automatically
   # pick up packages from the profile, but instead has a fixed set of packages
   # in its global database. The set of packages can be specified as an
   # argument to this function.
 
-  ghcWithPackages = pkgs : callPackage ../development/compilers/ghc/with-packages.nix {
-    ghc = ghc;  # refers to ghcPlain, but could be a wrapped ghc as well
+  ${haskellCompilerBinaryName + "WithPackages"} = pkgs : callPackage haskellCompilerWithPackagesPackage {
+    haskellCompiler = haskellCompiler;  # refers to ghcPlain, but could be a wrapped ghc as well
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
@@ -465,7 +474,7 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   compactStringFix = callPackage ../development/libraries/haskell/compact-string-fix {};
 
-  compdata = if (pkgs.stdenv.lib.versionOlder "7.8" ghc.version)
+  compdata = if ((haskellCompilerBinaryName == "ghc") && (pkgs.stdenv.lib.versionOlder "7.8" haskellCompiler.version))
                then callPackage ../development/libraries/haskell/compdata {}
                else null;
 
@@ -1250,7 +1259,7 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   hsdns = callPackage ../development/libraries/haskell/hsdns {};
 
-  hsemail = if (pkgs.stdenv.lib.versionOlder ghc.version "7") then null else
+  hsemail = if ((haskellCompilerBinaryName == "ghc") && (pkgs.stdenv.lib.versionOlder haskellCompiler.version "7")) then null else
     callPackage ../development/libraries/haskell/hsemail {};
 
   hslua = callPackage ../development/libraries/haskell/hslua {
@@ -2509,7 +2518,7 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   textStreamDecode = callPackage ../development/libraries/haskell/text-stream-decode {};
 
-  tfRandom = if (pkgs.stdenv.lib.versionOlder ghc.version "7") then null else
+  tfRandom = if ((haskellCompilerBinaryName == "ghc") && (pkgs.stdenv.lib.versionOlder haskellCompiler.version "7")) then null else
     callPackage ../development/libraries/haskell/tf-random {};
 
   these = callPackage ../development/libraries/haskell/these {};
@@ -2971,7 +2980,7 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
       extension = self : super : {
         hyperlinkSource = false;
         configureFlags = super.configureFlags or "" +
-          pkgs.lib.optionalString (pkgs.stdenv.lib.versionOlder "6.12" ghc.version) " --ghc-option=-rtsopts";
+          pkgs.lib.optionalString ((haskellCompilerBinaryName == "ghc") && (pkgs.stdenv.lib.versionOlder "6.12" haskellCompiler.version)) " --ghc-option=-rtsopts";
       };
     };
   };
