From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlnet: 3.7.7 -> 4.1.1
Date: Sun, 05 Jun 2016 16:29:36 +0000
Message-ID: <16008.patch.a8ce7df79220@nixpkgs.nixlore.dev>
In-Reply-To: <16008@nixpkgs.nixlore.dev>
References: <16008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16008/commits/a8ce7df792208d7f7ea2957ed47fc31804be67ee
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ocamlnet/default.nix           | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocamlnet/default.nix b/pkgs/development/ocaml-modules/ocamlnet/default.nix
index 8ef940e75b00..e67eebeb7a05 100644
--- a/pkgs/development/ocaml-modules/ocamlnet/default.nix
+++ b/pkgs/development/ocaml-modules/ocamlnet/default.nix
@@ -1,20 +1,19 @@
-{stdenv, fetchurl, ncurses, ocaml, findlib, ocaml_pcre, camlzip, openssl, ocaml_ssl, cryptokit }:
+{ stdenv, fetchurl, pkgconfig, ncurses, ocaml, findlib, ocaml_pcre, camlzip
+, gnutls, nettle }:
 
 let
   ocaml_version = (builtins.parseDrvName ocaml.name).version;
 in
 
 stdenv.mkDerivation {
-  name = "ocamlnet-3.7.7";
+  name = "ocamlnet-4.1.1";
 
   src = fetchurl {
-    url = http://download.camlcity.org/download/ocamlnet-3.7.7.tar.gz;
-    sha256 = "02bnks9jshpq9nqva5lky5hl009yp19cgvf1izjca620hx54d3jv";
+    url = http://download.camlcity.org/download/ocamlnet-4.1.1.tar.gz;
+    sha256 = "1z0j542dfzfimsn4asw1ycb4ww561pv92cz6s6kxazvgx60c5rb1";
   };
 
-  buildInputs = [ncurses ocaml findlib ocaml_pcre camlzip openssl ocaml_ssl cryptokit];
-
-  propagatedbuildInputs = [ncurses ocaml_pcre camlzip openssl ocaml_ssl cryptokit];
+  buildInputs = [ ncurses ocaml findlib ocaml_pcre camlzip gnutls pkgconfig nettle ];
 
   createFindlibDestdir = true;
 
@@ -23,10 +22,9 @@ stdenv.mkDerivation {
   preConfigure = ''
     configureFlagsArray=(
       -bindir $out/bin
-      -enable-ssl
+      -enable-gnutls
       -enable-zip
       -enable-pcre
-      -enable-crypto
       -disable-gtk2
       -with-nethttpd
       -datadir $out/lib/ocaml/${ocaml_version}/ocamlnet
