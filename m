From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] rocqPackages.CertiRocq: extract theories filter and inline overrideAttrs
Date: Fri, 18 Dec 2026 10:28:05 +0000
Message-ID: <604141.patch.282064537669@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/282064537669f10a470c40c9bf6b892e9de5387d
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102805.ZRfbdK0m64T-a5SbToyfoE2lBJN7YRtnqe_eo1byQ18@z>

Assisted-by: OpenCode (openai/gpt-6.3-astra)
---
 .../rocq-modules/CertiRocq/default.nix        | 48 +++++++++----------
 1 file changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 52b97146be95..47fb1f57d143 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -99,24 +99,12 @@ let
   };
 
   # Filter local checkouts before building so plugin changes keep the same cache key.
-  # Filtering a fetched release at evaluation time would require import-from-derivation.
-  mkTheories =
-    args:
-    (mkRocqDerivation args).overrideAttrs (
-      old:
-      lib.optionalAttrs (!lib.isDerivation old.src && old.src != "") {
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
-      }
-    );
+  theoriesFilter =
+    src: path: _:
+    let
+      rel = lib.removePrefix "${toString src}/" path;
+    in
+    rel == "dune-project" || rel == "theories" || lib.hasPrefix "theories/" rel;
 
   certirocq_ =
     package:
@@ -126,10 +114,7 @@ let
       # that install only subdirectories of the same namespace.
       certirocq-deps = map certirocq_ (lib.optional (builtins.elem "core" deps) "theories" ++ deps);
       opam-name = "rocq-${lib.toLower pname}";
-      mkPackage = if package == "theories" then mkTheories else mkRocqDerivation;
-    in
-    mkPackage (
-      {
+      args = {
         inherit
           pname
           version
@@ -186,8 +171,23 @@ let
           dune install --prefix=$out --libdir "$OCAMLFIND_DESTDIR" ${opam-name}
           runHook postInstall
         '';
-      }
-    );
+      };
+      drv = mkRocqDerivation args;
+    in
+    if package == "theories" then
+      drv.overrideAttrs (
+        old:
+        # Filtering a fetched release would require import-from-derivation.
+        lib.optionalAttrs (!lib.isDerivation old.src && old.src != "") {
+          src = builtins.path {
+            name = "source";
+            path = old.src;
+            filter = theoriesFilter old.src;
+          };
+        }
+      )
+    else
+      drv;
 in
 if version == "0.9.1+9.1" then
   callPackage ./legacy.nix {
