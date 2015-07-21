From: "Samuel Rivas" <samuelrivas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Use ocaml 4.01 to compile packages that are not trivial to fix for ocaml 4.02
Date: Tue, 21 Jul 2015 20:46:55 +0000
Message-ID: <8931.patch.8ebeef2f8647@nixpkgs.nixlore.dev>
In-Reply-To: <8931@nixpkgs.nixlore.dev>
References: <8931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8931/commits/8ebeef2f8647c30fea431fa6828ebeba36c80a6a
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some packages that fail just because a dependency cannot be built with
ocaml 4.02. In order to upgrade to 4.02 those that fail directly we would need
to (at least):

  * add camlp4 to the derivation, as it is now a separate package (or use
  buildOcaml instead mkDerivation, so that it is added automagically)
  * Fix the build, since just adding camlp4 will not do it
---
 pkgs/top-level/all-packages.nix | 47 +++++++++++++++++++++++++++------
 1 file changed, 39 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8d6b975b057..c0d5fe62a52b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4236,7 +4236,9 @@ let
 
     base64 = callPackage ../development/ocaml-modules/base64 { };
 
-    bolt = callPackage ../development/ocaml-modules/bolt { };
+    bolt = callPackage ../development/ocaml-modules/bolt {
+      ocaml = ocamlPackages_4_01_0.ocaml;
+    };
 
     bitstring_2_0_4 = callPackage ../development/ocaml-modules/bitstring/2.0.4.nix { };
     bitstring_git   = callPackage ../development/ocaml-modules/bitstring { };
@@ -4619,7 +4621,27 @@ let
 
   };
 
-  ocamlPackages = recurseIntoAttrs ocamlPackages_4_02_1;
+  ocamlPackages = (recurseIntoAttrs ocamlPackages_4_02_1)
+  // { # Don't compile correctly on 4.02 (need fixing)
+       inherit (ocamlPackages_4_01_0)
+       camlimages_4_0
+       bolt
+       ocaml_optcomp
+       eliom
+       ocpBuild
+       ocpIndent
+       ulex
+       ocp-index;
+
+       # Depend on things in the list above
+       inherit (ocamlPackages_4_01_0)
+       ocsigen_deriving
+       js_of_ocaml
+       vg
+       mezzo
+       ojquery
+       acgtk;
+     };
   ocamlPackages_3_10_0 = (mkOcamlPackages ocaml_3_10_0 pkgs.ocamlPackages_3_10_0)
   // { lablgtk = ocamlPackages_3_10_0.lablgtk_2_14; };
   ocamlPackages_3_11_2 = (mkOcamlPackages ocaml_3_11_2 pkgs.ocamlPackages_3_11_2)
@@ -4633,13 +4655,17 @@ let
 
   ocaml_make = callPackage ../development/ocaml-modules/ocamlmake { };
 
-  ocaml-top = callPackage ../development/tools/ocaml/ocaml-top { };
+  ocaml-top = callPackage ../development/tools/ocaml/ocaml-top {
+    ocamlPackages = ocamlPackages_4_01_0;
+  };
 
   opa = callPackage ../development/compilers/opa {
     ocamlPackages = ocamlPackages_4_00_1;
   };
 
-  opam_1_0_0 = callPackage ../development/tools/ocaml/opam/1.0.0.nix { };
+  opam_1_0_0 = callPackage ../development/tools/ocaml/opam/1.0.0.nix {
+    inherit (ocamlPackages_4_01_0) ocaml;
+  };
   opam_1_1 = callPackage ../development/tools/ocaml/opam/1.1.nix {
     inherit (ocamlPackages_4_01_0) ocaml;
   };
@@ -5612,6 +5638,7 @@ let
   noweb = callPackage ../development/tools/literate-programming/noweb { };
 
   omake = callPackage ../development/tools/ocaml/omake { };
+
   omake_rc1 = callPackage ../development/tools/ocaml/omake/0.9.8.6-rc1.nix { };
 
   opengrok = callPackage ../development/tools/misc/opengrok { };
@@ -6307,10 +6334,10 @@ let
   glpk = callPackage ../development/libraries/glpk { };
 
   glsurf = callPackage ../applications/science/math/glsurf {
-    inherit (ocamlPackages) lablgl findlib ocaml_mysql mlgmp;
+    inherit (ocamlPackages_4_01_0) ocaml lablgl findlib ocaml_mysql mlgmp;
     libpng = libpng12;
     giflib = giflib_4_1;
-    camlimages = ocamlPackages.camlimages_4_0;
+    camlimages = ocamlPackages_4_01_0.camlimages_4_0;
   };
 
   gmime = callPackage ../development/libraries/gmime { };
@@ -12010,7 +12037,9 @@ let
 
   mjpg-streamer = callPackage ../applications/video/mjpg-streamer { };
 
-  mldonkey = callPackage ../applications/networking/p2p/mldonkey { };
+  mldonkey = callPackage ../applications/networking/p2p/mldonkey {
+    inherit (ocamlPackages_4_01_0) ocaml;
+  };
 
   mmex = callPackage ../applications/office/mmex { };
 
@@ -14354,7 +14383,9 @@ let
 
   lean = callPackage ../applications/science/logic/lean {};
 
-  leo2 = callPackage ../applications/science/logic/leo2 {};
+  leo2 = callPackage ../applications/science/logic/leo2 {
+    inherit (ocamlPackages_4_01_0) ocaml;
+  };
 
   logisim = callPackage ../applications/science/logic/logisim {};
 
