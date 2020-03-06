From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/30] treewide: add comments on where native inputs are needed
Date: Fri, 06 Mar 2020 01:59:54 +0000
Message-ID: <81858.patch.e9c2957c1465@nixpkgs.nixlore.dev>
In-Reply-To: <81858@nixpkgs.nixlore.dev>
References: <81858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81858/commits/e9c2957c1465838c27c7a67e56a6ade95033eefd
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

makes it more clear why this happens

Co-Authored-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/development/libraries/pango/default.nix     | 3 ++-
 pkgs/development/libraries/webkitgtk/default.nix | 4 ++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index 6b4332a4d54b..f37a6972c25e 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -22,7 +22,8 @@ in stdenv.mkDerivation rec {
   outputs = [ "bin" "dev" "out" ] ++ optional (!stdenv.isDarwin) "devdoc";
 
   nativeBuildInputs = [
-    meson ninja glib
+    meson ninja
+    glib # for glib-mkenum
     pkgconfig gobject-introspection gtk-doc docbook_xsl docbook_xml_dtd_43
   ];
   buildInputs = [
diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 98259e1b034d..4262be2882d0 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -98,8 +98,8 @@ stdenv.mkDerivation rec {
     pkgconfig
     python3
     ruby
-    glib
-    wayland
+    glib # for gdbus-codegen
+    wayland # for wayland-scanner
   ];
 
   buildInputs = [
