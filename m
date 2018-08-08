From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] libbytesize: fix tests, more or less
Date: Wed, 08 Aug 2018 17:55:37 +0000
Message-ID: <44739.patch.5ba079ed78f8@nixpkgs.nixlore.dev>
In-Reply-To: <44739@nixpkgs.nixlore.dev>
References: <44739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44739/commits/5ba079ed78f84634f3bf0fe5205e43803ff141c4
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libbytesize/default.nix          | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libbytesize/default.nix b/pkgs/development/libraries/libbytesize/default.nix
index f1dcf60b3b94..05593275a20f 100644
--- a/pkgs/development/libraries/libbytesize/default.nix
+++ b/pkgs/development/libraries/libbytesize/default.nix
@@ -1,12 +1,11 @@
 { stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, gettext
 , gtk-doc, libxslt, docbook_xml_dtd_43, docbook_xsl
-, python3, pcre, gmp, mpfr
+, python2Packages, python3, pcre, gmp, mpfr
 }:
 
-let
-  version = "1.3";
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   name = "libbytesize-${version}";
+  version = "1.3";
 
   src = fetchFromGitHub {
     owner = "storaged-project";
@@ -21,6 +20,17 @@ in stdenv.mkDerivation rec {
 
   buildInputs = [ pcre gmp mpfr ];
 
+  # canary_tests.sh needs systemd =/ and some python modules not packaged in nixpkgs
+  postPatch = ''
+    sed -i 's/canary_tests.sh//g' tests/Makefile.am
+  '';
+
+  postConfigure = ''
+    patchShebangs tests
+  '';
+
+  checkInputs = with python2Packages; [ python six ];
+
   meta = with stdenv.lib; {
     description = "A tiny library providing a C “class” for working with arbitrary big sizes in bytes";
     homepage = src.meta.homepage;
