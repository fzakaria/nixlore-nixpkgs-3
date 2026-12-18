From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] rocqPackages.CertiRocq: generate subpackages and keep the reader plugin internal
Date: Fri, 18 Dec 2026 10:28:09 +0000
Message-ID: <604141.patch.3a6d2a079fb4@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/3a6d2a079fb479ceaececa10bf81beb5e141555f
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102809.Oxjy2EcqRdSYpNFmq4zimBPOa-qX-ARr8YR07csP8ag@z>

Follow MetaRocq's dependency graph pattern, build the plugin through passthru.tests, and update vochecker maintainers.
---
 .../rocq-modules/CertiRocq/default.nix        | 166 +++++++++++-------
 .../rocq-modules/vochecker/default.nix        |  40 +----
 pkgs/top-level/coq-packages.nix               |   1 -
 pkgs/top-level/rocq-packages.nix              |   1 -
 4 files changed, 105 insertions(+), 103 deletions(-)

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 0114bae7ff61..80d3b3f9a3a3 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -8,11 +8,14 @@
   compcert,
   wasmcert,
   metarocq-unstable,
+  vochecker,
   ExtLib,
   version ? null,
 }:
 
 let
+  repo = "certirocq";
+  owner = "CertiRocq";
   defaultVersion =
     let
       case = rocq: cc: wc: out: {
@@ -35,85 +38,118 @@ let
       ]
       null;
 
-  meta = {
-    maintainers = with lib.maintainers; [
-      womeier
-      _4ever2
+  release."unstable-2026-12-18" = {
+    # Use the split-package fix until it lands upstream.
+    owner = "womeier";
+    rev = "1fd74160552f33f09f05815071715b356179e84f";
+    hash = "sha256-TXv1XzgLVFV1b2LBTmtFHz4QA8fVe96o/eO6KsmQu3c=";
+  };
+  releaseRev = v: "v${v}";
+
+  # CertiRocq packages and their dependencies.
+  packages = {
+    core = [ ];
+    vanilla = [ "core" ];
+    compiler = [ "vanilla" ];
+    checker = [ "vanilla" ];
+    cli = [
+      "compiler"
+      "checker"
     ];
-    license = lib.licenses.mit;
+    voreader-plugin = [ "cli" ];
+  };
+
+  packageInfo = {
+    core = {
+      pname = "CertiRocq";
+      description = "Verified compiler for Rocq, optimized plugin and C runtime";
+    };
+    vanilla = {
+      pname = "CertiRocq-vanilla";
+      description = "CertiRocq plugin extracted without optimizations";
+    };
+    compiler = {
+      pname = "CertiRocqc";
+      description = "Bootstrapped CertiRocq compiler";
+    };
+    checker = {
+      pname = "CertiRocqchk";
+      description = "Bootstrapped CertiRocq checker";
+    };
+    cli = {
+      pname = "CertiRocq-cli";
+      description = "Command-line interface to the CertiRocq compiler and checker";
+    };
+    voreader-plugin = {
+      pname = "voreader-plugin";
+      description = "Verified Rocq .vo reader compiled by CertiRocq";
+    };
   };
 
   certirocq_ =
-    pname: description: args:
+    package:
+    let
+      certirocq-deps = map certirocq_ packages.${package};
+      inherit (packageInfo.${package}) pname description;
+      opam-name = "rocq-${lib.toLower pname}";
+    in
     mkRocqDerivation (
       {
-        inherit pname version defaultVersion;
-        owner = "CertiRocq";
-        repo = "certirocq";
-        opam-name = "rocq-${lib.toLower pname}";
-        release."unstable-2026-12-18" = {
-          # Use the split-package fix until it lands upstream.
-          owner = "womeier";
-          rev = "1fd74160552f33f09f05815071715b356179e84f";
-          hash = "sha256-TXv1XzgLVFV1b2LBTmtFHz4QA8fVe96o/eO6KsmQu3c=";
-        };
-        releaseRev = v: "v${v}";
+        inherit
+          pname
+          version
+          defaultVersion
+          release
+          releaseRev
+          repo
+          owner
+          opam-name
+          ;
         useDune = true;
-        meta = meta // {
+        propagatedBuildInputs =
+          certirocq-deps
+          ++ lib.optionals (package == "core") [
+            gmp
+            wasmcert
+            compcert
+            ExtLib
+            metarocq-unstable.erasure
+            metarocq-unstable.safechecker
+          ]
+          ++ lib.optional (package == "voreader-plugin") vochecker;
+        passthru =
+          lib.mapAttrs (name: _: certirocq_ name) (removeAttrs packages [ "voreader-plugin" ])
+          // lib.optionalAttrs (package == "core") {
+            tests.voreader-plugin = certirocq_ "voreader-plugin";
+          };
+
+        meta = {
           inherit description;
+          maintainers = with lib.maintainers; [
+            womeier
+            _4ever2
+          ];
+          license = lib.licenses.mit;
         };
       }
-      // args
+      // lib.optionalAttrs (package == "core") {
+        # The plugin invokes clang when compiling generated C in downstream projects.
+        propagatedNativeBuildInputs = [ clang ];
+      }
+      // lib.optionalAttrs (package == "cli") {
+        buildInputs = [ rocq-core.ocamlPackages.cmdliner ];
+        # The executable has no coq/user-contrib tree for mkRocqDerivation to relocate.
+        installPhase = ''
+          runHook preInstall
+          dune install --prefix=$out --libdir "$OCAMLFIND_DESTDIR" ${opam-name}
+          runHook postInstall
+        '';
+      }
     );
-
-  core = certirocq_ "CertiRocq" "Verified compiler for Rocq, optimized plugin and C runtime" {
-    propagatedBuildInputs = [
-      gmp
-      wasmcert
-      compcert
-      ExtLib
-      metarocq-unstable.erasure
-      metarocq-unstable.safechecker
-    ];
-    # The plugin invokes clang when compiling generated C in downstream projects.
-    propagatedNativeBuildInputs = [ clang ];
-    passthru = {
-      inherit
-        vanilla
-        compiler
-        checker
-        cli
-        ;
-    };
-  };
-
-  vanilla = certirocq_ "CertiRocq-vanilla" "CertiRocq plugin extracted without optimizations" {
-    propagatedBuildInputs = [ core ];
-  };
-
-  compiler = certirocq_ "CertiRocqc" "Bootstrapped CertiRocq compiler" {
-    propagatedBuildInputs = [ vanilla ];
-  };
-  checker = certirocq_ "CertiRocqchk" "Bootstrapped CertiRocq checker" {
-    propagatedBuildInputs = [ vanilla ];
-  };
-  cli = certirocq_ "CertiRocq-cli" "Command-line interface to the CertiRocq compiler and checker" {
-    propagatedBuildInputs = [
-      compiler
-      checker
-    ];
-    buildInputs = [ rocq-core.ocamlPackages.cmdliner ];
-    # The executable has no coq/user-contrib tree for mkRocqDerivation to relocate.
-    installPhase = ''
-      runHook preInstall
-      dune install --prefix=$out --libdir "$OCAMLFIND_DESTDIR" rocq-certirocq-cli
-      runHook postInstall
-    '';
-  };
 in
 if version == "0.9.1+9.1" then
   callPackage ./legacy.nix {
     inherit compcert wasmcert;
   }
 else
-  core
+  certirocq_ "core"
diff --git a/pkgs/development/rocq-modules/vochecker/default.nix b/pkgs/development/rocq-modules/vochecker/default.nix
index 2770bee614db..59c0a52d7175 100644
--- a/pkgs/development/rocq-modules/vochecker/default.nix
+++ b/pkgs/development/rocq-modules/vochecker/default.nix
@@ -1,10 +1,8 @@
 {
   lib,
   mkCoqDerivation,
-  mkRocqDerivation,
   coq,
   metarocq-unstable,
-  CertiRocq-cli,
   version ? null,
 }:
 
@@ -34,13 +32,10 @@ let
       moveToOutput bin/voreader "$voreader"
     '';
 
-    passthru = {
-      reader = vochecker.voreader // {
-        meta = vochecker.meta // {
-          mainProgram = "voreader";
-        };
+    passthru.reader = vochecker.voreader // {
+      meta = vochecker.meta // {
+        mainProgram = "voreader";
       };
-      inherit plugin;
     };
 
     meta = {
@@ -48,38 +43,11 @@ let
       mainProgram = "vochk";
       maintainers = with lib.maintainers; [
         womeier
-        _4ever2
+        cohencyril
       ];
       license = lib.licenses.mit;
     };
   };
 
-  plugin = mkRocqDerivation {
-    pname = "voreader-plugin";
-    owner = "CertiRocq";
-    repo = "certirocq";
-    opam-name = "rocq-voreader-plugin";
-
-    # The plugin lives in the CLI's bootstrap tree and must match its revision.
-    defaultVersion =
-      if CertiRocq-cli.meta.rocqFilter or false then
-        null
-      else
-        {
-          inherit (CertiRocq-cli) version;
-          fetcher = _: CertiRocq-cli.src;
-        };
-
-    useDune = true;
-    propagatedBuildInputs = [
-      CertiRocq-cli
-      vochecker
-    ];
-
-    meta = {
-      description = "Verified Rocq .vo reader compiled by CertiRocq";
-      inherit (vochecker.meta) maintainers license;
-    };
-  };
 in
 vochecker
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index 9b6724d4539d..3353bc20f482 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -259,7 +259,6 @@ let
       verified-extraction = callPackage ../development/rocq-modules/verified-extraction { };
       vochecker = callPackage ../development/rocq-modules/vochecker { };
       voreader = self.vochecker.reader;
-      voreader-plugin = self.vochecker.plugin;
       Vpl = callPackage ../development/rocq-modules/Vpl { };
       VplTactic = callPackage ../development/rocq-modules/VplTactic { };
       vscoq-language-server = callPackage ../development/rocq-modules/vscoq-language-server { };
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index 52daaa769134..6229c41c46ef 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -258,7 +258,6 @@ let
       verified-extraction = callPackage ../development/rocq-modules/verified-extraction { };
       vochecker = callPackage ../development/rocq-modules/vochecker { };
       voreader = self.vochecker.reader;
-      voreader-plugin = self.vochecker.plugin;
       Vpl = callPackage ../development/rocq-modules/Vpl { };
       VplTactic = callPackage ../development/rocq-modules/VplTactic { };
       vsrocq-language-server = callPackage ../development/rocq-modules/vsrocq-language-server { };
