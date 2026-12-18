From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] rocqPackages.CertiRocq: keep theories in core and leave caching to upstream CI
Date: Fri, 18 Dec 2026 10:28:08 +0000
Message-ID: <604141.patch.527186301579@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/5271863015790619324c329914362918530d7f22
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (openai/gpt-6.3-astra)
---
 .../rocq-modules/CertiRocq/default.nix        | 41 ++++---------------
 1 file changed, 7 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index f5bac467fb18..2d8b2571332d 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -48,15 +48,10 @@ let
 
   # CertiRocq packages and their dependencies.
   packages = {
-    theories = {
-      pname = "CertiRocq-theories";
-      description = "Formalization and correctness proofs of the CertiRocq compiler";
-      deps = [ ];
-    };
     core = {
       pname = "CertiRocq";
       description = "Verified compiler for Rocq, optimized plugin and C runtime";
-      deps = [ "theories" ];
+      deps = [ ];
     };
     vanilla = {
       pname = "CertiRocq-vanilla";
@@ -104,9 +99,11 @@ let
       inherit (packages.${package}) pname description deps;
       # Dune resolves CertiRocq from the first matching directory, before plugins
       # that install only subdirectories of the same namespace.
-      certirocq-deps = map certirocq_ (lib.optional (builtins.elem "core" deps) "theories" ++ deps);
+      certirocq-deps = map certirocq_ deps;
       opam-name = "rocq-${lib.toLower pname}";
-      args = {
+    in
+    mkRocqDerivation (
+      {
         inherit
           pname
           version
@@ -118,23 +115,16 @@ let
           opam-name
           ;
         useDune = true;
-        # Until upstream ships a separate Dune package, keep the theory out of
-        # the optimized plugin's -p build and use the installed .vo files.
-        postPatch = ''
-          printf '\n(package (name rocq-certirocq-theories))\n' >> dune-project
-          substituteInPlace theories/dune \
-            --replace-fail '(package rocq-certirocq)' '(package rocq-certirocq-theories)'
-        '';
         propagatedBuildInputs =
           certirocq-deps
-          ++ lib.optionals (package == "theories") [
+          ++ lib.optionals (package == "core") [
+            gmp
             wasmcert
             compcert
             ExtLib
             metarocq-unstable.erasure
             metarocq-unstable.safechecker
           ]
-          ++ lib.optional (package == "core") gmp
           ++ lib.optional (package == "voreader-plugin") vochecker;
         passthru =
           lib.mapAttrs (name: _: certirocq_ name) (removeAttrs packages [ "voreader-plugin" ])
@@ -163,23 +153,6 @@ let
           dune install --prefix=$out --libdir "$OCAMLFIND_DESTDIR" ${opam-name}
           runHook postInstall
         '';
-      };
-    in
-    (mkRocqDerivation args).overrideAttrs (
-      old:
-      # Filter local checkouts so plugin changes keep the same theories cache key.
-      # Filtering a fetched release would require import-from-derivation.
-      lib.optionalAttrs (package == "theories" && !lib.isDerivation old.src && old.src != "") {
-        src = builtins.path {
-          name = "source";
-          path = old.src;
-          filter =
-            path: _:
-            let
-              rel = lib.removePrefix "${toString old.src}/" path;
-            in
-            rel == "dune-project" || rel == "theories" || lib.hasPrefix "theories/" rel;
-        };
       }
     );
 in
