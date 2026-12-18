From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] rocqPackages.metarocq: add a temporary 9.1 snapshot for CertiRocq and vochecker
Date: Fri, 18 Dec 2026 10:28:04 +0000
Message-ID: <604141.patch.1e4e87e23b23@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/1e4e87e23b23263ae1bc142fa6ed7c0f046db7f6
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102804.Is_B6Hu_rXyoU9wRhm1Ni3MX9zKt_2CFsZqm38luBk0@z>

---
 .../rocq-modules/CertiRocq/default.nix        |  8 +-
 .../rocq-modules/metarocq/9.1-dev.nix         |  9 --
 .../rocq-modules/metarocq/default.nix         | 99 ++++++++++---------
 .../rocq-modules/vochecker/default.nix        |  5 +-
 pkgs/top-level/coq-packages.nix               |  1 +
 pkgs/top-level/rocq-packages.nix              |  1 +
 6 files changed, 60 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/development/rocq-modules/metarocq/9.1-dev.nix

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 426c1ab06ce3..5ff0c7093ac6 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -7,7 +7,7 @@
   gmp,
   compcert,
   wasmcert,
-  metarocq,
+  metarocq-unstable,
   ExtLib,
   version ? null,
 }:
@@ -35,8 +35,6 @@ let
       ]
       null;
 
-  metarocq' = import ../metarocq/9.1-dev.nix metarocq;
-
   meta = {
     maintainers = with lib.maintainers; [
       womeier
@@ -72,8 +70,8 @@ let
       wasmcert
       compcert
       ExtLib
-      metarocq'.erasure
-      metarocq'.safechecker
+      metarocq-unstable.erasure
+      metarocq-unstable.safechecker
     ];
     # The plugin invokes clang when compiling generated C in downstream projects.
     propagatedNativeBuildInputs = [ clang ];
diff --git a/pkgs/development/rocq-modules/metarocq/9.1-dev.nix b/pkgs/development/rocq-modules/metarocq/9.1-dev.nix
deleted file mode 100644
index 808c86410924..000000000000
--- a/pkgs/development/rocq-modules/metarocq/9.1-dev.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-# CertiRocq and the .vo reader need the same unreleased MetaRocq theories.
-metarocq:
-metarocq.override {
-  # The development version selects MetaRocq's Dune build with bundled plugins.
-  version.location = {
-    rev = "0c4d8c6be4b04337bc56d721eaeb44c0a689a8ab";
-    hash = "sha256-xH2BUExPEdfZqG5spVz40jvtNUuqzOTw6DZRuIoPXbc=";
-  };
-}
diff --git a/pkgs/development/rocq-modules/metarocq/default.nix b/pkgs/development/rocq-modules/metarocq/default.nix
index 008bd02f8958..8e391aeffe0e 100644
--- a/pkgs/development/rocq-modules/metarocq/default.nix
+++ b/pkgs/development/rocq-modules/metarocq/default.nix
@@ -2,6 +2,7 @@
   lib,
   mkCoqDerivation,
   single ? false,
+  unstable ? false,
   coq,
   equations,
   ExtLib,
@@ -12,15 +13,20 @@
 let
   repo = "metarocq";
   owner = "MetaRocq";
+  # Temporary 9.1 snapshot for CertiRocq and vochecker until the next release.
+  snapshot = "unstable-2026-12-15";
   defaultVersion =
     let
       case = case: out: { inherit case out; };
     in
-    lib.switch coq.coq-version [
-      (case "9.2" "1.5.1-9.2")
-      (case "9.1" "1.5.1-9.1")
-      (case "9.0" "1.4-9.0.1")
-    ] null;
+    if unstable then
+      lib.switch coq.coq-version [ (case "9.1" snapshot) ] null
+    else
+      lib.switch coq.coq-version [
+        (case "9.2" "1.5.1-9.2")
+        (case "9.1" "1.5.1-9.1")
+        (case "9.0" "1.4-9.0.1")
+      ] null;
   release = {
     "1.4-9.0".hash = "sha256-5QecDAMkvgfDPZ7/jDfnOgcE+Eb1LTAozP7nz6nkuxg=";
     "1.4-9.0.1".hash = "sha256-zMUd2A6EG0LYK3L9ABQvS/Et4MDpSmf3Pxd9+IPNYkI=";
@@ -28,8 +34,13 @@ let
     "1.4.1-9.1".hash = "sha256-tzoAWX74lg7pArGVP11QBvDRKMvmGxXvrf3+1E3Y4DI=";
     "1.5.1-9.1".hash = "sha256-0iFnSzfbufn2XhJ8EPyWu3KIiHYwxfMVQa2KT6GSR7s=";
     "1.5.1-9.2".hash = "sha256-sinpbes0dEg2dGueu90ckY+qoyzeUS0uG6RrozHN86E=";
+    ${snapshot} = {
+      rev = "0c4d8c6be4b04337bc56d721eaeb44c0a689a8ab";
+      hash = "sha256-xH2BUExPEdfZqG5spVz40jvtNUuqzOTw6DZRuIoPXbc=";
+    };
   };
   releaseRev = v: "v${v}";
+  usesDune = v: v != null && (v == "dev" || v == snapshot || lib.versions.isGt "1.5.1-9.2" v);
 
   # list of core metarocq packages and their dependencies
   packages = {
@@ -111,7 +122,7 @@ let
           ]
           ++ metarocq-deps;
 
-          useDuneifVersion = v: v != null && (v == "dev" || lib.versions.isGt "1.5.1-9.2" v);
+          useDuneifVersion = usesDune;
 
           meta = {
             homepage = "https://metarocq.github.io/";
@@ -125,43 +136,41 @@ let
       );
       patched-derivation1 = derivation.overrideAttrs (
         o:
-        lib.optionalAttrs
-          (o.version != null && o.version != "dev" && lib.versions.isLe "1.5.1-9.2" o.version)
-          {
-            patchPhase = ''
-              patchShebangs ./configure.sh
-              patchShebangs ./template-rocq/update_plugin.sh
-              patchShebangs ./template-rocq/gen-src/to-lower.sh
-              patchShebangs ./safechecker-plugin/clean_extraction.sh
-              patchShebangs ./erasure-plugin/clean_extraction.sh
-              echo "CAMLFLAGS+=-w -60 # Unused module" >> ./safechecker/Makefile.plugin.local
-              sed -i -e 's/mv $i $newi;/mv $i tmp; mv tmp $newi;/' ./template-rocq/gen-src/to-lower.sh ./safechecker-plugin/clean_extraction.sh ./erasure-plugin/clean_extraction.sh
-            '';
-            configurePhase =
-              lib.optionalString (package == "all") pkgallMake
-              + ''
-                touch ${pkgpath}/metarocq-config
-              ''
-              +
-                lib.optionalString
-                  (lib.elem package [
-                    "erasure"
-                    "template-pcuic"
-                    "quotation"
-                    "safechecker-plugin"
-                    "erasure-plugin"
-                    "translations"
-                  ])
-                  ''
-                    echo  "-I ${template-rocq}/lib/coq/${coq.coq-version}/user-contrib/MetaRocq/Template/" > ${pkgpath}/metarocq-config
-                  ''
-              + lib.optionalString (package == "single") ''
-                ./configure.sh local
-              '';
-            preBuild = ''
-              cd ${pkgpath}
+        lib.optionalAttrs (o.version != null && !usesDune o.version) {
+          patchPhase = ''
+            patchShebangs ./configure.sh
+            patchShebangs ./template-rocq/update_plugin.sh
+            patchShebangs ./template-rocq/gen-src/to-lower.sh
+            patchShebangs ./safechecker-plugin/clean_extraction.sh
+            patchShebangs ./erasure-plugin/clean_extraction.sh
+            echo "CAMLFLAGS+=-w -60 # Unused module" >> ./safechecker/Makefile.plugin.local
+            sed -i -e 's/mv $i $newi;/mv $i tmp; mv tmp $newi;/' ./template-rocq/gen-src/to-lower.sh ./safechecker-plugin/clean_extraction.sh ./erasure-plugin/clean_extraction.sh
+          '';
+          configurePhase =
+            lib.optionalString (package == "all") pkgallMake
+            + ''
+              touch ${pkgpath}/metarocq-config
+            ''
+            +
+              lib.optionalString
+                (lib.elem package [
+                  "erasure"
+                  "template-pcuic"
+                  "quotation"
+                  "safechecker-plugin"
+                  "erasure-plugin"
+                  "translations"
+                ])
+                ''
+                  echo  "-I ${template-rocq}/lib/coq/${coq.coq-version}/user-contrib/MetaRocq/Template/" > ${pkgpath}/metarocq-config
+                ''
+            + lib.optionalString (package == "single") ''
+              ./configure.sh local
             '';
-          }
+          preBuild = ''
+            cd ${pkgpath}
+          '';
+        }
       );
       # plugins are now built as part of safechecker and erasure by the dune config
       patched-derivation2 = patched-derivation1.overrideAttrs (
@@ -172,8 +181,7 @@ let
               "safechecker"
               "erasure"
             ]
-            && o.version != null
-            && (o.version == "dev" || lib.versions.isGt "1.5.1-9.2" o.version)
+            && usesDune o.version
           )
           {
             propagatedBuildInputs = o.propagatedBuildInputs ++ [ template-pcuic ];
@@ -188,8 +196,7 @@ let
               "erasure-plugin"
               "all"
             ]
-            && o.version != null
-            && (o.version == "dev" || lib.versions.isGt "1.5.1-9.2" o.version)
+            && usesDune o.version
           )
           {
             configurePhase = ''
diff --git a/pkgs/development/rocq-modules/vochecker/default.nix b/pkgs/development/rocq-modules/vochecker/default.nix
index e9c2515ad1d6..4917790f14ea 100644
--- a/pkgs/development/rocq-modules/vochecker/default.nix
+++ b/pkgs/development/rocq-modules/vochecker/default.nix
@@ -2,13 +2,12 @@
   lib,
   mkCoqDerivation,
   coq,
-  metarocq,
+  metarocq-unstable,
   CertiRocq,
   version ? null,
 }:
 
 let
-  metarocq' = import ../metarocq/9.1-dev.nix metarocq;
   vochecker = mkCoqDerivation {
     pname = "vochecker";
     owner = "MetaRocq";
@@ -23,7 +22,7 @@ let
     };
 
     useDune = true;
-    propagatedBuildInputs = [ metarocq'.safechecker ];
+    propagatedBuildInputs = [ metarocq-unstable.safechecker ];
 
     # Dune installs both executables from the same extraction.
     outputs = [
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index ec1bd5c71dc6..9b6724d4539d 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -202,6 +202,7 @@ let
       metacoq-translations = self.metacoq.translations;
       metalib = callPackage ../development/rocq-modules/metalib { };
       metarocq = callPackage ../development/rocq-modules/metarocq { };
+      metarocq-unstable = self.metarocq.override { unstable = true; };
       metarocq-utils = self.metarocq.utils;
       metarocq-common = self.metarocq.common;
       metarocq-template = self.metarocq.template;
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index c3461b5fd1f6..52daaa769134 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -194,6 +194,7 @@ let
       metacoq-translations = self.metacoq.translations;
       metalib = callPackage ../development/rocq-modules/metalib { };
       metarocq = callPackage ../development/rocq-modules/metarocq { };
+      metarocq-unstable = self.metarocq.override { unstable = true; };
       metarocq-utils = self.metarocq.utils;
       metarocq-common = self.metarocq.common;
       metarocq-template = self.metarocq.template;
