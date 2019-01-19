From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.lablgtk: make glade support optional
Date: Sat, 19 Jan 2019 13:54:21 +0000
Message-ID: <54321.patch.6473000201a9@nixpkgs.nixlore.dev>
In-Reply-To: <54321@nixpkgs.nixlore.dev>
References: <54321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54321/commits/6473000201a956155385b899f80af175e7c3753c
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lablgtk/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lablgtk/default.nix b/pkgs/development/ocaml-modules/lablgtk/default.nix
index 6b01929db768..5966e2c5e87e 100644
--- a/pkgs/development/ocaml-modules/lablgtk/default.nix
+++ b/pkgs/development/ocaml-modules/lablgtk/default.nix
@@ -1,4 +1,8 @@
-{ stdenv, fetchurl, ocaml, findlib, pkgconfig, gtk2, libgnomecanvas, libglade, gtksourceview }:
+{ stdenv, fetchurl, ocaml, findlib, pkgconfig, gtk2, gtksourceview
+, gladeSupport ? !stdenv.isDarwin
+, libglade ? null
+, libgnomecanvas ? null
+}:
 
 let param =
   let check = stdenv.lib.versionAtLeast ocaml.version; in
@@ -22,7 +26,8 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ ocaml findlib gtk2 libgnomecanvas libglade gtksourceview ];
+  buildInputs = [ ocaml findlib gtk2 gtksourceview ]
+  ++ stdenv.lib.optionals gladeSupport [ libglade libgnomecanvas ];
 
   configureFlags = [ "--with-libdir=$(out)/lib/ocaml/${ocaml.version}/site-lib" ];
   buildFlags = "world";
