From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] rocqPackages.CertiRocq: group package metadata and dependencies
Date: Fri, 18 Dec 2026 10:28:02 +0000
Message-ID: <604141.patch.915d3658a4c3@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/915d3658a4c3e415bd71de0916ddea007528b4dc
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102802.Qm2rCowUb0mwiKujNbb-rPl0rOLc-R_2bAj2mDtdN2I@z>

Assisted-by: OpenCode (openai/gpt-6.3-astra)
---
 .../rocq-modules/CertiRocq/default.nix        | 49 +++++++++----------
 1 file changed, 23 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index f5341e1d87c0..2d8b2571332d 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -48,61 +48,58 @@ let
 
   # CertiRocq packages and their dependencies.
   packages = {
-    core = [ ];
-    vanilla = [ "core" ];
-    # Dune resolves the CertiRocq theory from the first matching directory.
-    # Put the core theories before packages that install only subdirectories.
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
 
   certirocq_ =
     package:
     let
-      certirocq-deps = map certirocq_ packages.${package};
-      inherit (packageInfo.${package}) pname description;
+      inherit (packages.${package}) pname description deps;
+      # Dune resolves CertiRocq from the first matching directory, before plugins
+      # that install only subdirectories of the same namespace.
+      certirocq-deps = map certirocq_ deps;
       opam-name = "rocq-${lib.toLower pname}";
     in
     mkRocqDerivation (
