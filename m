From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] rocqPackages.CertiRocq: build theories separately for cache reuse
Date: Fri, 18 Dec 2026 10:28:02 +0000
Message-ID: <604141.patch.05743ab8fefb@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/05743ab8fefb2c0f01d395a374311dc968937049
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102802.4AkpK_HIydkH9aZg1Yx4Bs8QW4pVUtvyhq5gzDKhUlI@z>

Assisted-by: OpenCode (openai/gpt-6.3-astra)
---
 .../rocq-modules/CertiRocq/default.nix        | 47 ++++++++++++++++---
 1 file changed, 41 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index f5341e1d87c0..289139c1a603 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -48,10 +48,9 @@ let
 
   # CertiRocq packages and their dependencies.
   packages = {
+    theories = [ ];
     core = [ ];
     vanilla = [ "core" ];
-    # Dune resolves the CertiRocq theory from the first matching directory.
-    # Put the core theories before packages that install only subdirectories.
     compiler = [
       "core"
       "vanilla"
@@ -72,6 +71,10 @@ let
   };
 
   packageInfo = {
+    theories = {
+      pname = "CertiRocq-theories";
+      description = "Formalization and correctness proofs of the CertiRocq compiler";
+    };
     core = {
       pname = "CertiRocq";
       description = "Verified compiler for Rocq, optimized plugin and C runtime";
@@ -98,14 +101,39 @@ let
     };
   };
 
+  # Filter local checkouts before building so plugin changes keep the same cache key.
+  # Filtering a fetched release at evaluation time would require import-from-derivation.
+  mkTheories =
+    args:
+    (mkRocqDerivation args).overrideAttrs (
+      old:
+      lib.optionalAttrs (!lib.isDerivation old.src && old.src != "") {
+        src = builtins.path {
+          name = "source";
+          path = old.src;
+          filter =
+            path: _:
+            let
+              rel = lib.removePrefix "${toString old.src}/" path;
+            in
+            rel == "dune-project" || rel == "theories" || lib.hasPrefix "theories/" rel;
+        };
+      }
+    );
+
   certirocq_ =
     package:
     let
-      certirocq-deps = map certirocq_ packages.${package};
+      # Dune resolves CertiRocq from the first matching directory, before plugins
+      # that install only subdirectories of the same namespace.
+      certirocq-deps = map certirocq_ (
+        lib.optional (package != "theories") "theories" ++ packages.${package}
+      );
       inherit (packageInfo.${package}) pname description;
       opam-name = "rocq-${lib.toLower pname}";
+      mkPackage = if package == "theories" then mkTheories else mkRocqDerivation;
     in
-    mkRocqDerivation (
+    mkPackage (
       {
         inherit
           pname
@@ -118,16 +146,23 @@ let
           opam-name
           ;
         useDune = true;
+        # Until upstream ships a separate Dune package, keep the theory out of
+        # the optimized plugin's -p build and use the installed .vo files.
+        postPatch = ''
+          printf '\n(package (name rocq-certirocq-theories))\n' >> dune-project
+          substituteInPlace theories/dune \
+            --replace-fail '(package rocq-certirocq)' '(package rocq-certirocq-theories)'
+        '';
         propagatedBuildInputs =
           certirocq-deps
-          ++ lib.optionals (package == "core") [
-            gmp
+          ++ lib.optionals (package == "theories") [
             wasmcert
             compcert
             ExtLib
             metarocq-unstable.erasure
             metarocq-unstable.safechecker
           ]
+          ++ lib.optional (package == "core") gmp
           ++ lib.optional (package == "voreader-plugin") vochecker;
         passthru =
           lib.mapAttrs (name: _: certirocq_ name) (removeAttrs packages [ "voreader-plugin" ])
