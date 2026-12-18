From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] rocqPackages.metarocq: match the Dune meta-package dependencies
Date: Fri, 18 Dec 2026 10:27:59 +0000
Message-ID: <604141.patch.46445df6493b@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/46445df6493b700f963c4550ba749c0cfd40c460
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102759.hrTJIDkIIalflZt7uYfu-YdUBL0ESwGzlF0o6A-E-o0@z>

The Dune snapshot bundles the plugins with safechecker and erasure and no longer provides rocq-metarocq-quotation.
---
 .../rocq-modules/CertiRocq/default.nix        |  2 +-
 .../rocq-modules/metarocq/default.nix         | 46 +++++++++++--------
 2 files changed, 29 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 2ea7120d7ae7..5ebb57507bf4 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -34,7 +34,7 @@ let
         wasmcert.version
       ]
       [
-        (case "9.1" (lib.versions.isGe "3.17") (lib.versions.isGe "2.2.2") "unstable-2026-12-18")
+        (case "9.1" "3.18" (lib.versions.isGe "2.2.2") "unstable-2026-12-18")
       ]
       null;
 
diff --git a/pkgs/development/rocq-modules/metarocq/default.nix b/pkgs/development/rocq-modules/metarocq/default.nix
index 8e391aeffe0e..37efb44ed2be 100644
--- a/pkgs/development/rocq-modules/metarocq/default.nix
+++ b/pkgs/development/rocq-modules/metarocq/default.nix
@@ -81,6 +81,13 @@ let
 
   template-pcuic = metarocq_ "template-pcuic";
   template-rocq = metarocq_ "template";
+  commonInputs = [
+    equations
+    ExtLib
+    stdlib
+    coq.ocamlPackages.zarith
+    coq.ocamlPackages.stdlib-shims
+  ];
 
   metarocq_ =
     package:
@@ -113,14 +120,7 @@ let
           opam-name = "rocq-metarocq-" + package;
 
           mlPlugin = true;
-          propagatedBuildInputs = [
-            equations
-            ExtLib
-            stdlib
-            coq.ocamlPackages.zarith
-            coq.ocamlPackages.stdlib-shims
-          ]
-          ++ metarocq-deps;
+          propagatedBuildInputs = commonInputs ++ metarocq-deps;
 
           useDuneifVersion = usesDune;
 
@@ -172,20 +172,30 @@ let
           '';
         }
       );
-      # plugins are now built as part of safechecker and erasure by the dune config
       patched-derivation2 = patched-derivation1.overrideAttrs (
         o:
-        lib.optionalAttrs
-          (
-            lib.elem package [
-              "safechecker"
-              "erasure"
-            ]
-            && usesDune o.version
-          )
+        if !usesDune o.version then
+          { }
+        else if package == "all" then
+          # rocq-metarocq.opam no longer includes quotation or separate plugin packages.
           {
-            propagatedBuildInputs = o.propagatedBuildInputs ++ [ template-pcuic ];
+            propagatedBuildInputs =
+              commonInputs
+              ++ map metarocq_ [
+                "safechecker"
+                "erasure"
+                "translations"
+              ];
           }
+        else
+          lib.optionalAttrs
+            (lib.elem package [
+              "safechecker"
+              "erasure"
+            ])
+            {
+              propagatedBuildInputs = o.propagatedBuildInputs ++ [ template-pcuic ];
+            }
       );
       patched-derivation3 = patched-derivation2.overrideAttrs (
         o:
