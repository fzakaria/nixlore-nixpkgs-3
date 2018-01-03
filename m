From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] haskell generic-builder: Fix Depedendencies
Date: Wed, 03 Jan 2018 06:19:55 +0000
Message-ID: <33368.patch.f0b34aed1f7c@nixpkgs.nixlore.dev>
In-Reply-To: <33368@nixpkgs.nixlore.dev>
References: <33368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33368/commits/f0b34aed1f7cbb688acb96087c98f3f9c4056c13
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea is cabal-install / `./Setup` will know about C headers and
libs, but the C compiler itself will not directly.

 - nativeGhc          -> depsBuildBuild
 - Setup.hs libraries -> nativeBuildInputs
 - other tools        -> nativeBuildInputs
 - libraries          -> (propagated)NativeBuildInputs

Also, I'm trying to start the process of smoothing over the differences
between our builder and shell env.

 - Everyone gets tools
 - Everyone only accesses C through Cabal
---
 pkgs/build-support/setup-hooks/no-cc-deps.sh  | 19 +++++
 pkgs/build-support/setup-hooks/no-ld-deps.sh  | 19 +++++
 .../haskell-modules/generic-builder.nix       | 80 ++++++++++++-------
 pkgs/development/haskell-modules/lib.nix      | 31 ++++---
 4 files changed, 105 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/build-support/setup-hooks/no-cc-deps.sh
 create mode 100644 pkgs/build-support/setup-hooks/no-ld-deps.sh

diff --git a/pkgs/build-support/setup-hooks/no-cc-deps.sh b/pkgs/build-support/setup-hooks/no-cc-deps.sh
new file mode 100644
index 000000000000..8074f9c2bb30
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/no-cc-deps.sh
@@ -0,0 +1,19 @@
+# Prevent ccWrapper_addCVars from firing
+set -u
+
+(( "$hostOffset" < 0 )) || return 0
+
+declare -na hooksVar="${pkgHookVarVars[$targetOffset]}"
+
+for hooks in "${hooksVar[@]}"; do
+    declare -na hooks
+    for i in "${!hooks[@]}"; do
+        if [[ "${hooks[i]}" == "ccWrapper_addCVars" ]]; then
+            hooks[i]=true
+        fi
+        unset i
+    done
+    unset hook
+done
+
+unset hookVar
diff --git a/pkgs/build-support/setup-hooks/no-ld-deps.sh b/pkgs/build-support/setup-hooks/no-ld-deps.sh
new file mode 100644
index 000000000000..65fe37d6d0ba
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/no-ld-deps.sh
@@ -0,0 +1,19 @@
+# Prevent bintoolsWrapper_addLDVar from firing
+set -u
+
+(( "$hostOffset" < 0 )) || return 0
+
+declare -na hooksVar="${pkgHookVarVars[$targetOffset]}"
+
+for hooks in "${hooksVar[@]}"; do
+    declare -na hooks
+    for i in "${!hooks[@]}"; do
+        if [[ "${hooks[i]}" == "bintoolsWrapper_addLDVars" ]]; then
+            hooks[i]=true
+        fi
+        unset i
+    done
+    unset hook
+done
+
+unset hookVar
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 29bcdfce2c93..06044883997e 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPackages, ghc
+{ stdenv, stdenvNoCC, buildPackages, ghc
 , jailbreak-cabal, hscolour, cpphs, nodejs
 , buildPlatform, hostPlatform
 }:
@@ -157,27 +157,42 @@ let
   isHaskellPkg = x: (x ? pname) && (x ? version) && (x ? env);
   isSystemPkg = x: !isHaskellPkg x;
 
-  allPkgconfigDepends = pkgconfigDepends ++ libraryPkgconfigDepends ++ executablePkgconfigDepends ++
-                        optionals doCheck testPkgconfigDepends ++ optionals doBenchmark benchmarkPkgconfigDepends;
+  allPkgconfigDepends =
+    pkgconfigDepends ++ libraryPkgconfigDepends ++ executablePkgconfigDepends
+    ++ optionals doCheck testPkgconfigDepends
+    ++ optionals doBenchmark benchmarkPkgconfigDepends;
+  maybePropagatedBuildInputs =
+    buildDepends ++ libraryHaskellDepends ++ executableHaskellDepends;
+  otherBuildInputs =
+    extraLibraries ++ librarySystemDepends ++ executableSystemDepends ++ allPkgconfigDepends
+    ++ optionals doCheck
+         (testDepends ++ testHaskellDepends ++ testSystemDepends ++ testToolDepends)
+    ++ optionals doBenchmark
+         (benchmarkDepends ++ benchmarkHaskellDepends ++ benchmarkSystemDepends ++ benchmarkToolDepends);
+
+  depsBuildBuild = [ nativeGhc ];
+  nativeBuildInputs =
+    [ ghc removeReferencesTo ]
+    ++ optional (allPkgconfigDepends != []) pkgconfig
+    ++ setupHaskellDepends
+    ++ buildTools ++ libraryToolDepends ++ executableToolDepends
+    ++ [
+      # HACK with `stdenvNoCC` cause these hooks needs to come after
+      stdenv.cc
+      ../../build-support/setup-hooks/no-cc-deps.sh
+      ../../build-support/setup-hooks/no-ld-deps.sh
+    ];
+  buildInputs = otherBuildInputs ++ optionals (!hasActiveLibrary) maybePropagatedBuildInputs;
+  propagatedBuildInputs = optionals hasActiveLibrary maybePropagatedBuildInputs;
+
+  allBuildInputs = buildInputs ++ propagatedBuildInputs;
+
+  ghcEnv = ghc.withPackages (_: stdenv.lib.filter isHaskellPkg allBuildInputs);
 
-  nativeBuildInputs = optional (allPkgconfigDepends != []) pkgconfig ++
-                      buildTools ++ libraryToolDepends ++ executableToolDepends ++ [ removeReferencesTo ];
-  propagatedBuildInputs = buildDepends ++ libraryHaskellDepends ++ executableHaskellDepends;
-  otherBuildInputs = setupHaskellDepends ++ extraLibraries ++ librarySystemDepends ++ executableSystemDepends ++
-                     optionals (allPkgconfigDepends != []) allPkgconfigDepends ++
-                     optionals doCheck (testDepends ++ testHaskellDepends ++ testSystemDepends ++ testToolDepends) ++
-                     # ghcjs's hsc2hs calls out to the native hsc2hs
-                     optional isGhcjs nativeGhc ++
-                     optionals doBenchmark (benchmarkDepends ++ benchmarkHaskellDepends ++ benchmarkSystemDepends ++ benchmarkToolDepends);
-  allBuildInputs = propagatedBuildInputs ++ otherBuildInputs;
-
-  haskellBuildInputs = stdenv.lib.filter isHaskellPkg allBuildInputs;
-  systemBuildInputs = stdenv.lib.filter isSystemPkg allBuildInputs;
+  setupCommand = "./Setup";
 
-  ghcEnv = ghc.withPackages (p: haskellBuildInputs);
+  nativeGhcCommand = "${nativeGhc.targetPrefix}ghc";
 
-  setupBuilder = if isCross then "${nativeGhc}/bin/ghc" else ghcCommand;
-  setupCommand = "./Setup";
   ghcCommand' = if isGhcjs then "ghcjs" else "ghc";
   ghcCommand = "${ghc.targetPrefix}${ghcCommand'}";
   ghcCommandCaps= toUpper ghcCommand';
@@ -186,7 +201,7 @@ in
 
 assert allPkgconfigDepends != [] -> pkgconfig != null;
 
-stdenv.mkDerivation ({
+stdenvNoCC.mkDerivation ({
   name = "${pname}-${version}";
 
   outputs = if (args ? outputs) then args.outputs else ([ "out" ] ++ (optional enableSeparateDataOutput "data") ++ (optional enableSeparateDocOutput "doc"));
@@ -200,9 +215,7 @@ stdenv.mkDerivation ({
 
   inherit src;
 
-  inherit nativeBuildInputs;
-  buildInputs = otherBuildInputs ++ optionals (!hasActiveLibrary) propagatedBuildInputs;
-  propagatedBuildInputs = optionals hasActiveLibrary propagatedBuildInputs;
+  inherit depsBuildBuild nativeBuildInputs buildInputs propagatedBuildInputs;
 
   LANG = "en_US.UTF-8";         # GHC needs the locale configured during the Haddock phase.
 
@@ -220,7 +233,6 @@ stdenv.mkDerivation ({
     runHook preSetupCompilerEnvironment
 
     echo "Build with ${ghc}."
-    export PATH="${ghc}/bin:$PATH"
     ${optionalString (hasActiveLibrary && hyperlinkSource) "export PATH=${hscolour}/bin:$PATH"}
 
     packageConfDir="$TMPDIR/package.conf.d"
@@ -271,7 +283,7 @@ stdenv.mkDerivation ({
     done
 
     echo setupCompileFlags: $setupCompileFlags
-    ${setupBuilder} $setupCompileFlags --make -o Setup -odir $TMPDIR -hidir $TMPDIR $i
+    ${nativeGhcCommand} $setupCompileFlags --make -o Setup -odir $TMPDIR -hidir $TMPDIR $i
 
     runHook postCompileBuildDriver
   '';
@@ -377,20 +389,26 @@ stdenv.mkDerivation ({
     # TODO: fetch the self from the fixpoint instead
     haddockDir = self: if doHaddock then "${docdir self.doc}/html" else null;
 
-    env = stdenv.mkDerivation {
+    env = stdenvNoCC.mkDerivation {
       name = "interactive-${pname}-${version}-environment";
-      buildInputs = systemBuildInputs;
-      nativeBuildInputs = [ ghcEnv ];
+      inherit depsBuildBuild;
+      nativeBuildInputs = [ ghcEnv ] ++ stdenv.lib.tail nativeBuildInputs;
+      buildInputs = stdenv.lib.filter isSystemPkg allBuildInputs;
       LANG = "en_US.UTF-8";
       LOCALE_ARCHIVE = optionalString stdenv.isLinux "${glibcLocales}/lib/locale/locale-archive";
       shellHook = ''
+        for x in "''${pkgsHostHost[@]}" "''${pkgsHostTarget[@]}"; do
+          if [ -d "$p/include" ]; then
+            CABAL_CONFIG+=" --extra-include-dirs=$p/include"
+          fi
+          if [ -d "$p/lib" ]; then
+            CABAL_CONFIG+=" --extra-lib-dirs=$p/lib"
+          fi
+        done
         export NIX_${ghcCommandCaps}="${ghcEnv}/bin/${ghcCommand}"
         export NIX_${ghcCommandCaps}PKG="${ghcEnv}/bin/${ghcCommand}-pkg"
         # TODO: is this still valid?
         export NIX_${ghcCommandCaps}_DOCDIR="${ghcEnv}/share/doc/ghc/html"
-        export LD_LIBRARY_PATH="''${LD_LIBRARY_PATH:+''${LD_LIBRARY_PATH}:}${
-          makeLibraryPath (filter (x: !isNull x) systemBuildInputs)
-        }"
         ${if isHaLVM
             then ''export NIX_${ghcCommandCaps}_LIBDIR="${ghcEnv}/lib/HaLVM-${ghc.version}"''
             else ''export NIX_${ghcCommandCaps}_LIBDIR="${ghcEnv}/lib/${ghcCommand}-${ghc.version}"''}
diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
index 6a724130d254..ae0b55133062 100644
--- a/pkgs/development/haskell-modules/lib.nix
+++ b/pkgs/development/haskell-modules/lib.nix
@@ -181,6 +181,7 @@ rec {
   # Divide the build inputs of the package into useful sets.
   extractBuildInputs = ghc:
     { setupHaskellDepends ? [], extraLibraries ? []
+    , buildTools ? [], libraryToolDepends ? [], executableToolDepends ? []
     , librarySystemDepends ? [], executableSystemDepends ? []
     , pkgconfigDepends ? [], libraryPkgconfigDepends ? []
     , executablePkgconfigDepends ? [], testPkgconfigDepends ? []
@@ -200,31 +201,35 @@ rec {
           executablePkgconfigDepends ++
           lib.optionals doCheck testPkgconfigDepends ++
           lib.optionals doBenchmark benchmarkPkgconfigDepends;
+        maybePropagatedBuildInputs =
+          buildDepends ++ libraryHaskellDepends ++ executableHaskellDepends;
         otherBuildInputs =
-          setupHaskellDepends ++ extraLibraries ++
-          librarySystemDepends ++ executableSystemDepends ++
+          extraLibraries ++ librarySystemDepends ++ executableSystemDepends ++
           allPkgconfigDepends ++
           lib.optionals doCheck ( testDepends ++ testHaskellDepends ++
                                   testSystemDepends ++ testToolDepends
                                 ) ++
           # ghcjs's hsc2hs calls out to the native hsc2hs
-          lib.optional isGhcjs nativeGhc ++
           lib.optionals doBenchmark ( benchmarkDepends ++
                                       benchmarkHaskellDepends ++
                                       benchmarkSystemDepends ++
                                       benchmarkToolDepends
                                     );
-        propagatedBuildInputs =
-          buildDepends ++ libraryHaskellDepends ++
-          executableHaskellDepends;
-        allBuildInputs = propagatedBuildInputs ++ otherBuildInputs;
+        depsBuildBuild = [ nativeGhc ];
+        nativeBuildInputs =
+          setupHaskellDepends
+          ++ buildTools ++ libraryToolDepends ++ executableToolDepends;
+
+        allBuildInputs = maybePropagatedBuildInputs ++ otherBuildInputs;
         isHaskellPartition =
           lib.partition isHaskellPkg allBuildInputs;
-    in
-      { haskellBuildInputs = isHaskellPartition.right;
-        systemBuildInputs = isHaskellPartition.wrong;
-        inherit propagatedBuildInputs otherBuildInputs
-          allPkgconfigDepends;
-      };
+    in {
+      inherit
+        allPkgconfigDepends
+        maybePropagatedBuildInputs otherBuildInputs
+        depsBuildBuild nativeBuildInputs;
+      haskellBuildInputs = isHaskellPartition.right;
+      systemBuildInputs = isHaskellPartition.wrong;
+    };
 
 }
