From: "Thomas Strobel" <4ZKTUB6TEP74PYJOPWIR013S2AV29YUBW5F9ZH2F4D5UMJUJ6S@hash.domains>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add pkgs.haskell.devel
Date: Fri, 05 Jan 2018 15:06:12 +0000
Message-ID: <33465.patch.803934776014@nixpkgs.nixlore.dev>
In-Reply-To: <33465@nixpkgs.nixlore.dev>
References: <33465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33465/commits/80393477601487a714cb304106fa14998353397e
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide a function to setup a Haskell development environment.
---
 .../development/haskell-modules/devel-env.nix | 187 ++++++++++++++++++
 .../haskell-modules/generic-builder.nix       |   5 +
 .../haskell-modules/make-package-set.nix      |   3 +
 pkgs/top-level/haskell-packages.nix           |   4 +
 4 files changed, 199 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/devel-env.nix

diff --git a/pkgs/development/haskell-modules/devel-env.nix b/pkgs/development/haskell-modules/devel-env.nix
new file mode 100644
index 000000000000..2df961b966b3
--- /dev/null
+++ b/pkgs/development/haskell-modules/devel-env.nix
@@ -0,0 +1,187 @@
+# This expression results in a function that sets up
+# a development environment.
+
+{ # package-set used for non-haskell dependencies (all of nixpkgs)
+  pkgs
+
+, # haskell packages
+  packages
+}:
+
+# configuration parameters of development environment
+#
+# example:
+#
+# {
+#   compilers = {
+#     ghcHEAD = {
+#       cabal-roots = [ ./. ];
+#       source-overrides = { pipes = 0.5.1; };
+#       extra-packages = p: [ p.intero ];
+#     };
+#     ghcjsHEAD = {
+#       cabal-roots = [ ./. ];
+#     };
+#   };
+#
+#   common = {
+#     extra-packages = p: [ p.hspec ];
+#     package-tweaks = with pkgs.haskell.lib; { servant = doJailbreak; };
+#   };
+#
+#   extra-pkgs = [
+#     pkgs.cabal-install
+#     pkgs.stack
+#   ];
+# }
+config_arg:
+
+let
+  applyTweaks = x: self: pkgs.lib.mapAttrs (n: v: v (builtins.getAttr n self)) x;
+
+  verifyParameters =
+   { name ? "Haskell-development-environment"
+   , compilers ? {}
+   , common ? {}
+   , extra-pkgs ? []
+   }: { inherit name compilers common; extraPkgs = extra-pkgs; };
+
+  verifyParametersCommon =
+    { source-overrides ? {}
+    , package-tweaks ? {}
+    , defaults ? {}
+    , extra-packages ? p:[]
+    }: { inherit source-overrides defaults; overrides = applyTweaks package-tweaks; pkgsList = extra-packages; };
+
+  verifyParametersCompiler =
+    { cabal-roots ? []
+    , source-overrides ? {}
+    , package-tweaks ? {}
+    , defaults ? {}
+    , extra-packages ? p:[]
+    }: { roots = cabal-roots; inherit source-overrides defaults; overrides = applyTweaks package-tweaks; pkgsList = extra-packages; };
+
+
+  # monoid interface for exports of .../haskell-modules/generic-builder.nix
+  emptyExport = {
+    haskellBuildInputs=[];
+    systemBuildInputs=[];
+    pnames=[];
+  };
+  appendExport = a: b: {
+    haskellBuildInputs = a.haskellBuildInputs ++ b.haskellBuildInputs;
+    systemBuildInputs = a.systemBuildInputs ++ b.systemBuildInputs;
+    pnames = a.pnames ++ b.pnames;
+  };
+
+
+  # implementation
+
+  input = verifyParameters config_arg;
+  common = verifyParametersCommon input.common;
+
+  # for nix-build
+  buildPackages = n: v:
+    let
+      verified = verifyParametersCompiler v;
+      haskellPackages = packages.${n}.extendHaskellPackages {
+        overrides = (x: { mkDerivation = y: x.mkDerivation (y // common.defaults // verified.defaults); } // common.overrides x // verified.overrides x);
+        source-overrides = common.source-overrides // verified.source-overrides;
+      };
+      releases = pkgs.lib.foldr
+         (x: a: let p = haskellPackages.callCabal2nix (builtins.baseNameOf x) x {}; in a // { ${p.pname} = p; })
+         {} verified.roots;
+    in
+      pkgs.lib.genAttrs (builtins.attrNames releases) (x: builtins.getAttr x (haskellPackages.extend (_: _: releases)));
+
+
+  # for nix-shell
+  baseHaskellPackages = pkgs.lib.mapAttrsToList (n: v:
+    let
+      verified = verifyParametersCompiler v;
+    in {
+      haskellPackages = packages.${n}.extendHaskellPackages {
+        overrides = (x: { mkDerivation = y: x.mkDerivation (y // common.defaults // verified.defaults); } // common.overrides x // verified.overrides x);
+        source-overrides = common.source-overrides // verified.source-overrides;
+      };
+      inherit (verified) roots pkgsList;
+    }
+  ) input.compilers;
+
+  exports = builtins.map (
+    { haskellPackages, roots, pkgsList }:
+    {
+      inherit haskellPackages roots pkgsList;
+    } // (
+      pkgs.lib.foldr
+        (x: a: appendExport a (haskellPackages.callCabal2nix (builtins.baseNameOf x) x {}).export)
+        emptyExport roots
+    )
+  ) baseHaskellPackages;
+
+  localPackages = pkgs.lib.foldr (x: a: a ++ x.pnames) [] exports;
+
+  uniquePname = list:
+    if list == []
+    then []
+    else
+      let
+        x = pkgs.lib.head list;
+        xs = uniquePname (pkgs.lib.drop 1 list);
+      in
+        [x] ++ builtins.filter (y: y.pname != x.pname) xs;
+
+  filteredExports = builtins.map (x:
+    {
+      inherit (x) haskellPackages roots systemBuildInputs pkgsList;
+      haskellBuildInputs = uniquePname (
+        builtins.filter
+         (y: !(builtins.elem y.pname localPackages))
+         (x.haskellBuildInputs ++ (y: common.pkgsList y ++ x.pkgsList y) x.haskellPackages)
+      );
+    }
+  ) exports;
+
+  compilerEnvs = builtins.map (x:
+    { inherit (x) haskellPackages roots;
+      ghcEnv = x.haskellPackages.ghc.withPackages (p: x.haskellBuildInputs);
+    }
+  ) filteredExports;
+
+  systemBuildInputs = pkgs.lib.foldr (x: a: a ++ x.systemBuildInputs) [] exports;
+
+  mkCompilerShellHook = { haskellPackages, ghcEnv, ... }:
+    let
+      ghc = haskellPackages.ghc;
+      ghcCommand' = if (ghc.isGhcjs or false) then "ghcjs" else "ghc";
+      crossPrefix = if (ghc.cross or null) != null then "${ghc.cross.config}-" else "";
+      ghcCommand = "${crossPrefix}${ghcCommand'}";
+      ghcCommandCaps= pkgs.stdenv.lib.toUpper ghcCommand';
+    in ''
+      export NIX_${ghcCommandCaps}="${ghcEnv}/bin/${ghcCommand}"
+      export NIX_${ghcCommandCaps}PKG="${ghcEnv}/bin/${ghcCommand}-pkg"
+      # TODO: is this still valid?
+      export NIX_${ghcCommandCaps}_DOCDIR="${ghcEnv}/share/doc/ghc/html"
+    '';
+
+  mkLDLIBRARYShellHook = ''
+    export LD_LIBRARY_PATH="''${LD_LIBRARY_PATH:+''${LD_LIBRARY_PATH}:}${
+      pkgs.stdenv.lib.makeLibraryPath (builtins.filter (x: !isNull x) systemBuildInputs)
+    }"
+  '';
+
+  shellHook = "\n" + mkLDLIBRARYShellHook + "\n" + pkgs.lib.foldr (x: a: a + x) "" (builtins.map mkCompilerShellHook compilerEnvs);
+
+  develEnv = pkgs.stdenv.mkDerivation {
+    inherit (input) name;
+    LANG = "en_US.UTF-8";
+    LOCALE_ARCHIVE = pkgs.lib.optionalString pkgs.stdenv.isLinux "${pkgs.glibcLocales}/lib/locale/locale-archive";
+    nativeBuildInputs = (builtins.map (builtins.getAttr "ghcEnv") compilerEnvs) ++ [ systemBuildInputs ] ++ input.extraPkgs;
+    inherit shellHook;
+  };
+
+in
+  if pkgs.lib.inNixShell
+  then develEnv
+  else (pkgs.lib.mapAttrs buildPackages input.compilers) // { devel = develEnv; }
+
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 3e82003be43c..7e3c64b0dc57 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -379,6 +379,11 @@ stdenv.mkDerivation ({
         ${shellHook}
       '';
     };
+
+    export = {
+      inherit haskellBuildInputs systemBuildInputs;
+      pnames = [pname];
+    };
   };
 
   meta = { inherit homepage license platforms; }
diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 7ac0ef509f41..377cfac76416 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -184,6 +184,9 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
             (extensible-self.extend (pkgs.lib.composeExtensions (self.packageSourceOverrides source-overrides) overrides)).callCabal2nix name root {};
       in if pkgs.lib.inNixShell then drv.env else drv;
 
+    extendHaskellPackages = { source-overrides ? {}, overrides ? super: {} }:
+      extensible-self.extend (pkgs.lib.composeExtensions (self.packageSourceOverrides source-overrides) (self: overrides));
+
     ghcWithPackages = selectFrom: withPackages (selectFrom self);
 
     ghcWithHoogle = selectFrom:
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 7e52fdb29fcd..2cdd60c377cc 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -23,11 +23,15 @@ let
     inherit pkgs;
   };
 
+  haskellDevelEnv = import ../development/haskell-modules/devel-env.nix;
+
   callPackage = newScope { inherit haskellLib; };
 
 in rec {
   lib = haskellLib;
 
+  devel = haskellDevelEnv { inherit pkgs; inherit packages; };
+
   compiler = {
 
     ghc6102Binary = callPackage ../development/compilers/ghc/6.10.2-binary.nix { gmp = pkgs.gmp4; };
