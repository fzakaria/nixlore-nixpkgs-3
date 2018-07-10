From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] haskell: add core libraries logic
Date: Tue, 10 Jul 2018 19:16:02 +0000
Message-ID: <43300.patch.df01687d3f1c@nixpkgs.nixlore.dev>
In-Reply-To: <43300@nixpkgs.nixlore.dev>
References: <43300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43300/commits/df01687d3f1cce46a5171fef69bf3f822963aa13
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This moves core libraries in Haskell to its own derivations. This is
needed to avoid references to the GHC compiler ending up in binaries
built by GHC. Instead of referencing GHC directly, these binaries will
now link to the copies.

Unfortunately, for this to work, we need to know which GHC libraries
exist at evaluation time. This requires maintaining a list of the
builtin library names & their versions in the GHC compiler’s “libs”
attribute. A better way of handling this is needed.
---
 pkgs/development/compilers/ghc/8.2.2.nix      | 34 +++++++++++++++++++
 .../haskell-modules/generic-builder.nix       | 31 +++++++++++++++--
 2 files changed, 62 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/8.2.2.nix b/pkgs/development/compilers/ghc/8.2.2.nix
index d740a7ee673b..68f707843697 100644
--- a/pkgs/development/compilers/ghc/8.2.2.nix
+++ b/pkgs/development/compilers/ghc/8.2.2.nix
@@ -228,6 +228,40 @@ stdenv.mkDerivation rec {
 
     # Our Cabal compiler name
     haskellCompilerName = "ghc-8.2.2";
+
+    # Libraries included in this Haskell compiler
+    libraries = [
+      "rts"
+
+      "Cabal-2.0.1.0"
+      "array-0.5.2.0"
+      "base-4.10.1.0"
+      "binary-0.8.5.1"
+      "bytestring-0.10.8.2"
+      "containers-0.5.10.2"
+      "deepseq-1.4.3.0"
+      "directory-1.3.0.2"
+      "filepath-1.4.1.2"
+      "ghc-8.2.2"
+      "ghc-boot-8.2.2"
+      "ghc-boot-th-8.2.2"
+      "ghc-compact-0.1.0.0"
+      "ghc-prim-0.5.1.1"
+      "ghci-8.2.2"
+      "haskeline-0.7.4.0"
+      "hoopl-3.10.2.2"
+      "hpc-0.6.0.3"
+      "integer-gmp-1.0.1.0"
+      "pretty-1.1.3.3"
+      "process-1.6.1.0"
+      "template-haskell-2.12.0.0"
+      "terminfo-0.4.1.0"
+      "time-1.8.0.2"
+      "transformers-0.5.2.0"
+      "unix-2.7.2.2"
+      "xhtml-3000.2.2"
+    ];
+
   };
 
   meta = {
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 80274f515c52..67e99c1e923f 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -1,6 +1,6 @@
 { stdenv, buildPackages, buildHaskellPackages, ghc
 , jailbreak-cabal, hscolour, cpphs, nodejs
-, buildPlatform, hostPlatform
+, buildPlatform, hostPlatform, runCommand
 }:
 
 let
@@ -163,6 +163,8 @@ let
   ] ++ optionals dontStrip [
     "--disable-library-stripping"
     "--disable-executable-stripping"
+  ] ++ optionals (ghc ? libraries) [
+    "--ghc-option=-no-global-package-db"
   ] ++ optionals isGhcjs [
     "--ghcjs"
   ] ++ optionals isCross ([
@@ -183,7 +185,9 @@ let
                         optionals doCheck testPkgconfigDepends ++ optionals doBenchmark benchmarkPkgconfigDepends;
 
   depsBuildBuild = [ nativeGhc ];
-  nativeBuildInputs = [ ghc removeReferencesTo ] ++ optional (allPkgconfigDepends != []) pkgconfig ++
+  nativeBuildInputs = [ ghc removeReferencesTo ]
+                   ++ map (mkCoreLib ghc) (ghc.libraries or [])
+                   ++ optional (allPkgconfigDepends != []) pkgconfig ++
                       setupHaskellDepends ++
                       buildTools ++ libraryToolDepends ++ executableToolDepends ++
                       optionals doCheck testToolDepends ++
@@ -211,13 +215,34 @@ let
 
   nativeGhcCommand = "${nativeGhc.targetPrefix}ghc";
 
-  buildPkgDb = ghcName: packageConfDir: ''
+  buildPkgDb = ghcName: packageConfDir: optionalString (ghc ? libraries) ''
+    # Skip the ghc compiler. We want to avoid referencing it directly
+    # in the output. We don't care about nativeGhc currently because
+    # it doesn't end up in the output (but it might not hurt to do the
+    # same thing there)
+    if [ "$p" = "${ghc}" ]; then
+      continue
+    fi
+  '' + ''
     if [ -d "$p/lib/${ghcName}/package.conf.d" ]; then
       cp -f "$p/lib/${ghcName}/package.conf.d/"*.conf ${packageConfDir}/
       continue
     fi
   '';
 
+  # Make a derivation that is just a copy of one of GHC’s core
+  # libraries. This is done to prevent stuff built by GHC from
+  # referencing GHC itself.
+  mkCoreLib = ghc: pkg: runCommand pkg {} ''
+    install -D ${ghc}/lib/${ghc.name}/package.conf.d/${pkg}.conf \
+               $out/lib/${ghc.name}/package.conf.d/${pkg}.conf
+    cp -r ${ghc}/lib/${ghc.name}/${pkg} $out/lib/${ghc.name}/${pkg}
+    substituteInPlace $out/lib/${ghc.name}/package.conf.d/${pkg}.conf \
+      --replace ${ghc} $out
+    ${optionalString (pkg == "rts")
+        "cp -r ${ghc}/lib/${ghc.name}/include $out/lib/${ghc.name}/include"}
+  '';
+
 in
 
 assert allPkgconfigDepends != [] -> pkgconfig != null;
