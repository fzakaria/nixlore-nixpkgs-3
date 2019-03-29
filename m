From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gamehub: fix window launch
Date: Fri, 29 Mar 2019 10:56:29 +0000
Message-ID: <58530.patch.666a51b20802@nixpkgs.nixlore.dev>
In-Reply-To: <58530@nixpkgs.nixlore.dev>
References: <58530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58530/commits/666a51b20802c08f8c817cbb75968d92d958718b
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gamehub/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/gamehub/default.nix b/pkgs/games/gamehub/default.nix
index 5818770e8ac3..48cc40fb165f 100644
--- a/pkgs/games/gamehub/default.nix
+++ b/pkgs/games/gamehub/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, meson, ninja, pkgconfig, fetchFromGitHub, glib, vala, ctpl
+{ stdenv, meson, ninja, pkgconfig, fetchFromGitHub, glib, ctpl
 , libgee, libsoup, fcgi, pantheon, gtk3, webkitgtk, json-glib, sqlite
-, xml2, polkit, gobject-introspection, libunity }:
+, xml2, polkit, gobject-introspection, libunity, wrapGAppsHook }:
 
 stdenv.mkDerivation rec {
   pname = "gamehub";
@@ -20,10 +20,11 @@ stdenv.mkDerivation rec {
     ninja
     pkgconfig
     gobject-introspection
+    pantheon.vala
+    wrapGAppsHook
   ];
 
   buildInputs = [
-    vala
     pantheon.granite
     gtk3
     #ctpl
@@ -39,6 +40,10 @@ stdenv.mkDerivation rec {
     libunity
   ];
 
+  postInstall = ''
+    glib-compile-schemas $out/share/glib-2.0/schemas
+  '';
+
   meta = with stdenv.lib; {
     homepage = https://tkashkin.tk/projects/gamehub/;
     description = "Unified library for all your games, written in Vala using GTK+3";
