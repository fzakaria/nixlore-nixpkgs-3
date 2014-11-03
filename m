From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] ocamlPackages.lwt: update 2.4.5 to 2.4.6
Date: Mon, 03 Nov 2014 14:44:04 +0000
Message-ID: <4806.patch.d3645e6396c9@nixpkgs.nixlore.dev>
In-Reply-To: <4806@nixpkgs.nixlore.dev>
References: <4806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4806/commits/d3645e6396c9d02c1b28291851ecdfc6e3b31981
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lwt/default.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lwt/default.nix b/pkgs/development/ocaml-modules/lwt/default.nix
index 061dbb398fe2..12aaeb046579 100644
--- a/pkgs/development/ocaml-modules/lwt/default.nix
+++ b/pkgs/development/ocaml-modules/lwt/default.nix
@@ -1,25 +1,22 @@
-{stdenv, fetchgit, which, cryptopp, ocaml, findlib, ocaml_react, ocaml_ssl, libev, pkgconfig, ncurses, ocaml_oasis, ocaml_text, glib}:
+{stdenv, fetchurl, which, cryptopp, ocaml, findlib, ocaml_react, ocaml_ssl, libev, pkgconfig, ncurses, ocaml_oasis, ocaml_text, glib, camlp4, ppx_tools }:
 
 let
-  version = "2.4.5";
+  version = "2.4.6";
 in
 
 stdenv.mkDerivation {
-
-
   name = "ocaml-lwt-${version}";
 
-  src = fetchgit {
-    url = git://github.com/ocsigen/lwt;
-    rev = "refs/tags/${version}";
-    sha256 = "2bbf4f216dd62eeb765a89413f3b2b6d417a9c289ca49d595bb4d7a0545e343e";
+  src = fetchurl {
+    url = "https://github.com/ocsigen/lwt/archive/${version}.tar.gz";
+    sha256 = "1wczlr6akpr6i946p23b5v94brsywc0j724smrdqc0z64srwd44z";
   };
 
-  buildInputs = [ocaml_oasis pkgconfig which cryptopp ocaml findlib glib libev ncurses];
+  buildInputs = [ocaml_oasis pkgconfig which cryptopp ocaml findlib glib libev ncurses camlp4 ppx_tools ];
 
   propagatedBuildInputs = [ ocaml_react ocaml_ssl ocaml_text ];
 
-  configureFlags = [ "--enable-all" ];
+  #configureFlags = [ "--enable-all" ];
 
   createFindlibDestdir = true;
 
