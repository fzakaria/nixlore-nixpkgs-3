From: "Alexandre Esteves" <alexandre.fmp.esteves@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Cleanup
Date: Mon, 02 Dec 2019 06:11:44 +0000
Message-ID: <74821.patch.ffdd1d7d2bff@nixpkgs.nixlore.dev>
In-Reply-To: <74821@nixpkgs.nixlore.dev>
References: <74821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74821/commits/ffdd1d7d2bff59c0ce53b089a1fe90318fae5860
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/conduit/default.nix |  2 +-
 pkgs/development/ocaml-modules/ipaddr/default.nix  | 10 ++++------
 pkgs/development/ocaml-modules/macaddr/default.nix | 12 ++++--------
 3 files changed, 9 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/ocaml-modules/conduit/default.nix b/pkgs/development/ocaml-modules/conduit/default.nix
index fea302f84f0a..22538b87f6af 100644
--- a/pkgs/development/ocaml-modules/conduit/default.nix
+++ b/pkgs/development/ocaml-modules/conduit/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, buildDunePackage, ocaml
+{ stdenv, fetchFromGitHub, buildDunePackage
 , ppx_sexp_conv, sexplib
 , astring, ipaddr, macaddr, uri,
 }:
diff --git a/pkgs/development/ocaml-modules/ipaddr/default.nix b/pkgs/development/ocaml-modules/ipaddr/default.nix
index 3bb12eb6d017..691d2aba9aec 100644
--- a/pkgs/development/ocaml-modules/ipaddr/default.nix
+++ b/pkgs/development/ocaml-modules/ipaddr/default.nix
@@ -4,14 +4,12 @@
 
 buildDunePackage rec {
   pname = "ipaddr";
-  version = "3.1.0";
 
-  src = fetchurl {
-    url = "https://github.com/mirage/ocaml-${pname}/archive/v${version}.tar.gz";
-    sha256 = "1hi3v5dzg6h4qb268ch3h6v61gsc8bv21ajhb35z37v5nsdmyzbh";
-  };
+  inherit (macaddr) version src;
+
+  buildInputs = [ ounit ];
 
-  buildInputs = [ macaddr ounit sexplib ];
+  propagatedBuildInputs = [ macaddr ];
 
   doCheck = true;
 
diff --git a/pkgs/development/ocaml-modules/macaddr/default.nix b/pkgs/development/ocaml-modules/macaddr/default.nix
index cbcd656f7cb0..271a660bcc7e 100644
--- a/pkgs/development/ocaml-modules/macaddr/default.nix
+++ b/pkgs/development/ocaml-modules/macaddr/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, buildDunePackage, ocaml
+{ stdenv, fetchurl, buildDunePackage, ocaml
 , ppx_sexp_conv, sexplib
 }:
 
@@ -8,15 +8,11 @@ buildDunePackage rec {
 
   minimumOCamlVersion = "4.04";
 
-  src = fetchFromGitHub {
-    owner = "mirage";
-    repo = "ocaml-ipaddr";
-    rev = "v${version}";
-    sha256 = "0g7wgfn06z7fhdk4hlblf7b5k2ws56z0l73gk7189p5wvrmbavvx";
+  src = fetchurl {
+    url = "https://github.com/mirage/ocaml-ipaddr/archive/v${version}.tar.gz";
+    sha256 = "1hi3v5dzg6h4qb268ch3h6v61gsc8bv21ajhb35z37v5nsdmyzbh";
   };
 
-  buildInputs = [ sexplib ];
-
   propagatedBuildInputs = [ ppx_sexp_conv ];
 
   doCheck = false; # ipaddr and macaddr tests are together, which requires mutual dependency
