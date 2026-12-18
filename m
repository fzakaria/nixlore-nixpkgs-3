From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] rocqPackages.CertiRocq: group package metadata and dependencies
Date: Fri, 18 Dec 2026 10:28:03 +0000
Message-ID: <604141.patch.dc20e5a2946b@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/dc20e5a2946bc29332b9a830eedad3a14405eda2
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102803.wvikCZMrtMyLpbAf68EQtJqxkh2mBzl12Uk3tWdcKl8@z>

Assisted-by: OpenCode (openai/gpt-6.3-astra)
---
 .../rocq-modules/CertiRocq/default.nix        | 49 +++++++++----------
 1 file changed, 22 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 289139c1a603..22c7e4071593 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -48,56 +48,53 @@ let
 
   # CertiRocq packages and their dependencies.
   packages = {
-    theories = [ ];
-    core = [ ];
-    vanilla = [ "core" ];
-    compiler = [
-      "core"
-      "vanilla"
-    ];
-    checker = [
-      "core"
-      "vanilla"
-    ];
-    cli = [
-      "core"
-      "compiler"
-      "checker"
-    ];
-    voreader-plugin = [
-      "core"
-      "cli"
-    ];
-  };
-
-  packageInfo = {
     theories = {
       pname = "CertiRocq-theories";
       description = "Formalization and correctness proofs of the CertiRocq compiler";
+      deps = [ ];
     };
     core = {
       pname = "CertiRocq";
       description = "Verified compiler for Rocq, optimized plugin and C runtime";
+      deps = [ ];
     };
     vanilla = {
       pname = "CertiRocq-vanilla";
       description = "CertiRocq plugin extracted without optimizations";
+      deps = [ "core" ];
     };
     compiler = {
       pname = "CertiRocqc";
       description = "Bootstrapped CertiRocq compiler";
+      deps = [
+        "core"
+        "vanilla"
+      ];
     };
     checker = {
       pname = "CertiRocqchk";
       description = "Bootstrapped CertiRocq checker";
+      deps = [
+        "core"
+        "vanilla"
+      ];
     };
     cli = {
       pname = "CertiRocq-cli";
       description = "Command-line interface to the CertiRocq compiler and checker";
+      deps = [
+        "core"
+        "compiler"
+        "checker"
+      ];
     };
     voreader-plugin = {
       pname = "voreader-plugin";
       description = "Verified Rocq .vo reader compiled by CertiRocq";
+      deps = [
+        "core"
+        "cli"
+      ];
     };
   };
 
@@ -124,12 +121,10 @@ let
   certirocq_ =
     package:
     let
+      inherit (packages.${package}) pname description deps;
       # Dune resolves CertiRocq from the first matching directory, before plugins
       # that install only subdirectories of the same namespace.
-      certirocq-deps = map certirocq_ (
-        lib.optional (package != "theories") "theories" ++ packages.${package}
-      );
-      inherit (packageInfo.${package}) pname description;
+      certirocq-deps = map certirocq_ (lib.optional (package != "theories") "theories" ++ deps);
       opam-name = "rocq-${lib.toLower pname}";
       mkPackage = if package == "theories" then mkTheories else mkRocqDerivation;
     in
