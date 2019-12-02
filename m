From: "Alexandre Esteves" <alexandre.fmp.esteves@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Remove unused imports
Date: Mon, 02 Dec 2019 06:11:45 +0000
Message-ID: <74821.patch.fa169a8f0522@nixpkgs.nixlore.dev>
In-Reply-To: <74821@nixpkgs.nixlore.dev>
References: <74821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74821/commits/fa169a8f052286915a1cdfec1c64d4ea0ac75dc7
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ipaddr/default.nix  | 6 +++---
 pkgs/development/ocaml-modules/macaddr/default.nix | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ipaddr/default.nix b/pkgs/development/ocaml-modules/ipaddr/default.nix
index 691d2aba9aec..be76e413c36a 100644
--- a/pkgs/development/ocaml-modules/ipaddr/default.nix
+++ b/pkgs/development/ocaml-modules/ipaddr/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, buildDunePackage, ocaml
-, macaddr, ounit, sexplib
+{ lib, buildDunePackage
+, macaddr, ounit
 }:
 
 buildDunePackage rec {
@@ -13,7 +13,7 @@ buildDunePackage rec {
 
   doCheck = true;
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     homepage = https://github.com/mirage/ocaml-ipaddr;
     description = "A library for manipulation of IP (and MAC) address representations ";
     license = licenses.isc;
diff --git a/pkgs/development/ocaml-modules/macaddr/default.nix b/pkgs/development/ocaml-modules/macaddr/default.nix
index 271a660bcc7e..7061fdf5d5b8 100644
--- a/pkgs/development/ocaml-modules/macaddr/default.nix
+++ b/pkgs/development/ocaml-modules/macaddr/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, buildDunePackage, ocaml
-, ppx_sexp_conv, sexplib
+{ lib, fetchurl, buildDunePackage
+, ppx_sexp_conv
 }:
 
 buildDunePackage rec {
@@ -17,7 +17,7 @@ buildDunePackage rec {
 
   doCheck = false; # ipaddr and macaddr tests are together, which requires mutual dependency
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     homepage = https://github.com/mirage/ocaml-ipaddr;
     description = "A library for manipulation of MAC address representations";
     license = licenses.isc;
