From: "Matthew Bauer" <matthew.bauer@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] haskell: cleanup core libs
Date: Tue, 10 Jul 2018 19:16:05 +0000
Message-ID: <43300.patch.413455702590@nixpkgs.nixlore.dev>
In-Reply-To: <43300@nixpkgs.nixlore.dev>
References: <43300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43300/commits/4134557025909d93d6ffe279252fb558e601fc76
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move score libs to pkgs/development/haskell-modules/default.nix. This
seems like a better place for them.

Instead of doing “base = null;” we now can use the actual base here.
---
 pkgs/development/compilers/ghc/8.6.1.nix      |  2 +-
 .../configuration-ghc-8.6.x.nix               | 34 -------------------
 pkgs/development/haskell-modules/default.nix  | 23 +++++++++++--
 .../haskell-modules/generic-builder.nix       | 32 +++--------------
 4 files changed, 26 insertions(+), 65 deletions(-)

diff --git a/pkgs/development/compilers/ghc/8.6.1.nix b/pkgs/development/compilers/ghc/8.6.1.nix
index 43464b932f15..8948bc258745 100644
--- a/pkgs/development/compilers/ghc/8.6.1.nix
+++ b/pkgs/development/compilers/ghc/8.6.1.nix
@@ -222,7 +222,7 @@ stdenv.mkDerivation (rec {
       "deepseq-1.4.4.0"
       "directory-1.3.2.3"
       "filepath-1.4.2"
-      "ghc-8.6.0.20180627"
+      # "ghc-8.6.0.20180627"
       "ghc-boot-8.6.0.20180627"
       "ghc-boot-th-8.6.0.20180627"
       "ghc-compact-0.1.0.0"
diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
index 42712df3295b..1d28e2d185a0 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
@@ -7,40 +7,6 @@ self: super: {
   # This compiler version needs llvm 5.x.
   llvmPackages = pkgs.llvmPackages_5;
 
-  # Disable GHC 8.6.x core libraries.
-  array = null;
-  base = null;
-  binary = null;
-  bytestring = null;
-  Cabal = null;
-  containers = null;
-  deepseq = null;
-  directory = null;
-  filepath = null;
-  ghc-boot = null;
-  ghc-boot-th = null;
-  ghc-compact = null;
-  ghc-heap = null;
-  ghc-prim = null;
-  ghci = null;
-  haskeline = null;
-  hpc = null;
-  integer-gmp = null;
-  libiserv = null;
-  mtl = null;
-  parsec = null;
-  pretty = null;
-  process = null;
-  rts = null;
-  stm = null;
-  template-haskell = null;
-  terminfo = null;
-  text = null;
-  time = null;
-  transformers = null;
-  unix = null;
-  xhtml = null;
-
   # Use to be a core-library, but no longer is since GHC 8.4.x.
   hoopl = self.hoopl_3_10_2_2;
 
diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
index 7b512e46da80..7ac455958f55 100644
--- a/pkgs/development/haskell-modules/default.nix
+++ b/pkgs/development/haskell-modules/default.nix
@@ -18,6 +18,24 @@ let
     inherit stdenv haskellLib ghc buildHaskellPackages extensible-self all-cabal-hashes;
   };
 
+  # Create core library set. Each library listed in the GHC compiler’s
+  # libraries passthru is mapped to a scrapped package.
+  coreLibraries = self: super: let
+  # Make a derivation that is just a copy of one of GHC’s core
+  # libraries. This is done to prevent stuff built by GHC from
+  # referencing GHC itself.
+  mkCoreLib = ghc: pkg: rec {
+    inherit (builtins.parseDrvName pkg) name;
+    value = pkgs.runCommand pkg {} ''
+      install -D ${ghc}/lib/${ghc.name}/package.conf.d/${pkg}.conf \
+                 $out/lib/${ghc.name}/package.conf.d/${pkg}.conf
+      cp -r ${ghc}/lib/${ghc.name}/${pkg} $out/lib/${ghc.name}
+      for conf in $out/lib/${ghc.name}/package.conf.d/*.conf; do
+        substituteInPlace $conf --replace ${ghc} $out
+      done
+    '';
+  }; in builtins.listToAttrs (map (mkCoreLib ghc) (super.ghc.libraries or []));
+
   commonConfiguration = configurationCommon { inherit pkgs haskellLib; };
   nixConfiguration = configurationNix { inherit pkgs haskellLib; };
 
@@ -25,8 +43,9 @@ let
     (extends overrides
       (extends packageSetConfig
         (extends compilerConfig
-          (extends commonConfiguration
-            (extends nixConfiguration haskellPackages)))));
+          (extends coreLibraries
+            (extends commonConfiguration
+              (extends nixConfiguration haskellPackages))))));
 
 in
 
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index c8485f83ef06..5f0846a3a68c 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -1,6 +1,6 @@
 { stdenv, buildPackages, buildHaskellPackages, ghc
 , jailbreak-cabal, hscolour, cpphs, nodejs
-, buildPlatform, hostPlatform, runCommand
+, buildPlatform, hostPlatform
 }:
 
 let
@@ -185,15 +185,12 @@ let
                         optionals doCheck testPkgconfigDepends ++ optionals doBenchmark benchmarkPkgconfigDepends;
 
   depsBuildBuild = [ nativeGhc ];
-  nativeBuildInputs = [ ghc removeReferencesTo ]
-                   ++ optional (allPkgconfigDepends != []) pkgconfig ++
+  nativeBuildInputs = [ ghc removeReferencesTo ] ++ optional (allPkgconfigDepends != []) pkgconfig ++
                       setupHaskellDepends ++
                       buildTools ++ libraryToolDepends ++ executableToolDepends ++
                       optionals doCheck testToolDepends ++
                       optionals doBenchmark benchmarkToolDepends;
-  propagatedBuildInputs = buildDepends ++ libraryHaskellDepends
-                      ++ executableHaskellDepends ++ libraryFrameworkDepends
-                      ++ map (mkCoreLib ghc) (ghc.libraries or []);
+  propagatedBuildInputs = buildDepends ++ libraryHaskellDepends ++ executableHaskellDepends ++ libraryFrameworkDepends;
   otherBuildInputs = extraLibraries ++ librarySystemDepends ++ executableSystemDepends ++ executableFrameworkDepends ++
                      allPkgconfigDepends ++
                      optionals doCheck (testDepends ++ testHaskellDepends ++ testSystemDepends ++ testFrameworkDepends) ++
@@ -216,34 +213,13 @@ let
 
   nativeGhcCommand = "${nativeGhc.targetPrefix}ghc";
 
-  buildPkgDb = ghcName: packageConfDir: optionalString (ghc ? libraries) ''
-    # Skip the ghc compiler. We want to avoid referencing it directly
-    # in the output. We don't care about nativeGhc currently because
-    # it doesn't end up in the output (but it might not hurt to do the
-    # same thing there)
-    if [ "$p" = "${ghc}" ]; then
-      continue
-    fi
-  '' + ''
+  buildPkgDb = ghcName: packageConfDir: ''
     if [ -d "$p/lib/${ghcName}/package.conf.d" ]; then
       cp -f "$p/lib/${ghcName}/package.conf.d/"*.conf ${packageConfDir}/
       continue
     fi
   '';
 
-  # Make a derivation that is just a copy of one of GHC’s core
-  # libraries. This is done to prevent stuff built by GHC from
-  # referencing GHC itself.
-  mkCoreLib = ghc: pkg: runCommand pkg {} ''
-    install -D ${ghc}/lib/${ghc.name}/package.conf.d/${pkg}.conf \
-               $out/lib/${ghc.name}/package.conf.d/${pkg}.conf
-    cp -r ${ghc}/lib/${ghc.name}/${pkg} $out/lib/${ghc.name}/${pkg}
-    substituteInPlace $out/lib/${ghc.name}/package.conf.d/${pkg}.conf \
-      --replace ${ghc} $out
-    ${optionalString (pkg == "rts")
-        "cp -r ${ghc}/lib/${ghc.name}/include $out/lib/${ghc.name}/include"}
-  '';
-
 in
 
 assert allPkgconfigDepends != [] -> pkgconfig != null;
