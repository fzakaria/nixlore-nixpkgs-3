From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildOcaml: remove camlp4 dependency
Date: Wed, 31 Jul 2019 10:05:04 +0000
Message-ID: <65632.patch.ca2d637fd3fb@nixpkgs.nixlore.dev>
In-Reply-To: <65632@nixpkgs.nixlore.dev>
References: <65632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65632/commits/ca2d637fd3fbd24ca9f36a4d4cf2dc34b06f6fe8
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes the dependency on camlp4 for most packages that are built
with buildOcaml, making it easier to test these packages on recent
versions of OCaml where camlp4 might not yet be available.
---
 pkgs/build-support/ocaml/default.nix                   | 4 ++--
 pkgs/development/ocaml-modules/bin_prot/default.nix    | 3 ++-
 pkgs/development/ocaml-modules/comparelib/default.nix  | 3 ++-
 pkgs/development/ocaml-modules/herelib/default.nix     | 4 +++-
 pkgs/development/ocaml-modules/pa_bench/default.nix    | 4 ++--
 pkgs/development/ocaml-modules/pa_ounit/default.nix    | 4 +++-
 pkgs/development/ocaml-modules/pgocaml/default.nix     | 4 ++--
 pkgs/development/ocaml-modules/pipebang/default.nix    | 4 +++-
 pkgs/development/ocaml-modules/type_conv/112.01.01.nix | 4 +++-
 pkgs/development/ocaml-modules/typerep/default.nix     | 3 ++-
 pkgs/development/ocaml-modules/variantslib/default.nix | 3 ++-
 11 files changed, 26 insertions(+), 14 deletions(-)

diff --git a/pkgs/build-support/ocaml/default.nix b/pkgs/build-support/ocaml/default.nix
index cc2001c66e2e..7fbf8280b326 100644
--- a/pkgs/build-support/ocaml/default.nix
+++ b/pkgs/build-support/ocaml/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, writeText, ocaml, findlib, ocamlbuild, camlp4 }:
+{ stdenv, writeText, ocaml, findlib, ocamlbuild }:
 
 { name, version, buildInputs ? [],
   createFindlibDestdir ?  true,
@@ -19,7 +19,7 @@ in
 stdenv.mkDerivation (args // {
   name = "ocaml-${name}-${version}";
 
-  buildInputs = [ ocaml findlib ocamlbuild camlp4 ] ++ buildInputs;
+  buildInputs = [ ocaml findlib ocamlbuild ] ++ buildInputs;
 
   setupHook = if setupHook == null && hasSharedObjects
   then writeText "setupHook.sh" ''
diff --git a/pkgs/development/ocaml-modules/bin_prot/default.nix b/pkgs/development/ocaml-modules/bin_prot/default.nix
index bc075295cf33..084c7f76333b 100644
--- a/pkgs/development/ocaml-modules/bin_prot/default.nix
+++ b/pkgs/development/ocaml-modules/bin_prot/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildOcaml, fetchurl, ocaml, type_conv }:
+{ stdenv, buildOcaml, fetchurl, ocaml, camlp4, type_conv }:
 
 if stdenv.lib.versionAtLeast ocaml.version "4.06"
 then throw "bin_prot-112.24.00 is not available for OCaml ${ocaml.version}"
@@ -15,6 +15,7 @@ buildOcaml rec {
     sha256 = "dc0c978a825c7c123990af3317637c218f61079e6f35dc878260651084f1adb4";
   };
 
+  buildInputs = [ camlp4 ];
   propagatedBuildInputs = [ type_conv ];
 
   hasSharedObjects = true;
diff --git a/pkgs/development/ocaml-modules/comparelib/default.nix b/pkgs/development/ocaml-modules/comparelib/default.nix
index 8192fced97be..ca79c8423a11 100644
--- a/pkgs/development/ocaml-modules/comparelib/default.nix
+++ b/pkgs/development/ocaml-modules/comparelib/default.nix
@@ -1,4 +1,4 @@
-{stdenv, buildOcaml, fetchurl, type_conv}:
+{stdenv, buildOcaml, fetchurl, camlp4, type_conv}:
 
 buildOcaml rec {
   name = "comparelib";
@@ -11,6 +11,7 @@ buildOcaml rec {
     sha256 = "02l343drgi4200flfx73nzdk61zajwidsqjk9n80b2d37lvhazlf";
   };
 
+  buildInputs = [ camlp4 ];
   propagatedBuildInputs = [ type_conv ];
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/ocaml-modules/herelib/default.nix b/pkgs/development/ocaml-modules/herelib/default.nix
index c9a40b61437a..24bdf6574742 100644
--- a/pkgs/development/ocaml-modules/herelib/default.nix
+++ b/pkgs/development/ocaml-modules/herelib/default.nix
@@ -1,4 +1,4 @@
-{stdenv, buildOcaml, fetchurl}:
+{stdenv, buildOcaml, fetchurl, camlp4}:
 
 buildOcaml rec {
   version = "112.35.00";
@@ -11,6 +11,8 @@ buildOcaml rec {
     sha256 = "03rrlpjmnd8d1rzzmd112355m7a5bwn3vf90xkbc6gkxlad9cxbs";
   };
 
+  buildInputs = [ camlp4 ];
+
   meta = with stdenv.lib; {
     homepage = https://github.com/janestreet/herelib;
     description = "Syntax extension for inserting the current location";
diff --git a/pkgs/development/ocaml-modules/pa_bench/default.nix b/pkgs/development/ocaml-modules/pa_bench/default.nix
index 2b821cd6dd6f..fa0787600e44 100644
--- a/pkgs/development/ocaml-modules/pa_bench/default.nix
+++ b/pkgs/development/ocaml-modules/pa_bench/default.nix
@@ -1,4 +1,4 @@
-{stdenv, buildOcaml, fetchurl, type_conv, pa_ounit}:
+{stdenv, buildOcaml, fetchurl, camlp4, type_conv, pa_ounit}:
 
 buildOcaml rec {
   name = "pa_bench";
@@ -11,7 +11,7 @@ buildOcaml rec {
     sha256 = "1cd6291gdnk6h8ziclg6x3if8z5xy67nfz9gx8sx4k2cwv0j29k5";
   };
 
-  buildInputs = [ pa_ounit ];
+  buildInputs = [ camlp4 pa_ounit ];
   propagatedBuildInputs = [ type_conv ];
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/ocaml-modules/pa_ounit/default.nix b/pkgs/development/ocaml-modules/pa_ounit/default.nix
index 2471c855cf54..359f9a712718 100644
--- a/pkgs/development/ocaml-modules/pa_ounit/default.nix
+++ b/pkgs/development/ocaml-modules/pa_ounit/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildOcaml, ocaml, fetchurl, ounit }:
+{ stdenv, buildOcaml, ocaml, fetchurl, camlp4, ounit }:
 
 if stdenv.lib.versionAtLeast ocaml.version "4.06"
 then throw "pa_ounit is not available for OCaml ${ocaml.version}"
@@ -13,6 +13,8 @@ buildOcaml rec {
     sha256 = "0vi0p2hxcrdsl0319c9s8mh9hmk2i4ir6c6vrj8axkc37zkgc437";
   };
 
+  buildInputs = [ camlp4 ];
+
   propagatedBuildInputs = [ ounit ];
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/ocaml-modules/pgocaml/default.nix b/pkgs/development/ocaml-modules/pgocaml/default.nix
index f4d1ef829bb4..406e74a773ba 100644
--- a/pkgs/development/ocaml-modules/pgocaml/default.nix
+++ b/pkgs/development/ocaml-modules/pgocaml/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, buildOcaml, ocaml, calendar, csv, re }:
+{ stdenv, fetchurl, buildOcaml, ocaml, camlp4, calendar, csv, re }:
 
 if !stdenv.lib.versionAtLeast ocaml.version "4"
 then throw "pgocaml is not available for OCaml ${ocaml.version}"
@@ -12,7 +12,7 @@ buildOcaml {
     sha256 = "18lymxlvcf4nwxawkidq3pilsp5rhl0l8ifq6pjk3ssjlx9w53pg";
   };
 
-  buildInputs = [ ];
+  buildInputs = [ camlp4 ];
   propagatedBuildInputs = [ calendar csv re ];
 
   configureFlags = [ "--enable-p4" ];
diff --git a/pkgs/development/ocaml-modules/pipebang/default.nix b/pkgs/development/ocaml-modules/pipebang/default.nix
index 1ab1c5fa7bc5..80e4a275cf24 100644
--- a/pkgs/development/ocaml-modules/pipebang/default.nix
+++ b/pkgs/development/ocaml-modules/pipebang/default.nix
@@ -1,4 +1,4 @@
-{stdenv, buildOcaml, fetchurl}:
+{stdenv, buildOcaml, fetchurl, camlp4 }:
 
 buildOcaml rec {
   name = "pipebang";
@@ -11,6 +11,8 @@ buildOcaml rec {
     sha256 = "0acm2y8wxvnapa248lkgm0vcc44hlwhrjxqkx1awjxzcmarnxhfk";
   };
 
+  buildInputs = [ camlp4 ];
+
   meta = with stdenv.lib; {
     homepage = https://github.com/janestreet/pipebang;
     description = "Syntax extension to transform x |! f into f x";
diff --git a/pkgs/development/ocaml-modules/type_conv/112.01.01.nix b/pkgs/development/ocaml-modules/type_conv/112.01.01.nix
index c50d08dd1448..a8a1c4153c2e 100644
--- a/pkgs/development/ocaml-modules/type_conv/112.01.01.nix
+++ b/pkgs/development/ocaml-modules/type_conv/112.01.01.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, buildOcaml}:
+{stdenv, fetchurl, buildOcaml, camlp4}:
 
 buildOcaml rec {
   minimumSupportedOcamlVersion = "4.02";
@@ -11,6 +11,8 @@ buildOcaml rec {
     sha256 = "1718yl2q8zandrs4xqffkfmssfld1iz62dzcqdm925735c1x01fk";
   };
 
+  buildInputs = [ camlp4 ];
+
   meta = {
     homepage = https://github.com/janestreet/type_conv/;
     description = "Support library for preprocessor type conversions";
diff --git a/pkgs/development/ocaml-modules/typerep/default.nix b/pkgs/development/ocaml-modules/typerep/default.nix
index 9500579e2458..8f2df3c25559 100644
--- a/pkgs/development/ocaml-modules/typerep/default.nix
+++ b/pkgs/development/ocaml-modules/typerep/default.nix
@@ -1,4 +1,4 @@
-{stdenv, buildOcaml, fetchurl, type_conv}:
+{stdenv, buildOcaml, fetchurl, camlp4, type_conv}:
 
 buildOcaml rec {
   name = "typerep";
@@ -11,6 +11,7 @@ buildOcaml rec {
     sha256 = "4f1ab611a00aaf774e9774b26b687233e0c70d91f684415a876f094a9969eada";
   };
 
+  buildInputs = [ camlp4 ];
   propagatedBuildInputs = [ type_conv ];
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/ocaml-modules/variantslib/default.nix b/pkgs/development/ocaml-modules/variantslib/default.nix
index 425383a64854..197a5c4323ec 100644
--- a/pkgs/development/ocaml-modules/variantslib/default.nix
+++ b/pkgs/development/ocaml-modules/variantslib/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildOcaml, ocaml, fetchurl, type_conv }:
+{ stdenv, buildOcaml, ocaml, fetchurl, camlp4, type_conv }:
 
 if stdenv.lib.versionAtLeast ocaml.version "4.06"
 then throw "variantslib-109.15.03 is not available for OCaml ${ocaml.version}"
@@ -15,6 +15,7 @@ buildOcaml rec {
     sha256 = "a948dcdd4ca54786fe0646386b6e37a9db03bf276c6557ea374d82740bf18055";
   };
 
+  buildInputs = [ camlp4 ];
   propagatedBuildInputs = [ type_conv ];
 
   meta = with stdenv.lib; {
