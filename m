From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ibus: 1.5.13 -> 1.5.14
Date: Fri, 30 Sep 2016 01:40:26 +0000
Message-ID: <19094.patch.9caa721e66a0@nixpkgs.nixlore.dev>
In-Reply-To: <19094@nixpkgs.nixlore.dev>
References: <19094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19094/commits/9caa721e66a0cb299f09663d9cd2cae03480cce6
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes: https://github.com/ibus/ibus/releases/tag/1.5.14
---
 pkgs/tools/inputmethods/ibus/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
index 8720674d3aff..58afb638b470 100644
--- a/pkgs/tools/inputmethods/ibus/default.nix
+++ b/pkgs/tools/inputmethods/ibus/default.nix
@@ -1,17 +1,18 @@
 { stdenv, fetchurl, makeWrapper
 , intltool, isocodes, pkgconfig
 , python3, pygobject3
-, gtk2, gtk3, atk, dconf, glib
+, gtk2, gtk3, atk, dconf, glib, json_glib
 , dbus, libnotify, gobjectIntrospection, wayland
+, nodePackages
 }:
 
 stdenv.mkDerivation rec {
   name = "ibus-${version}";
-  version = "1.5.13";
+  version = "1.5.14";
 
   src = fetchurl {
     url = "https://github.com/ibus/ibus/releases/download/${version}/${name}.tar.gz";
-    sha256 = "1wd5azlsgdih8qw6gi15rv130s6d90846n3r1ccwmp6z882xhwzd";
+    sha256 = "0g4x02d7j5w1lfn4zvmzsq93h17lajgn9d7hlvr6pws28vz40ax4";
   };
 
   postPatch = ''
@@ -29,12 +30,14 @@ stdenv.mkDerivation rec {
     "--disable-memconf"
     "--enable-ui"
     "--enable-python-library"
+    "--with-emoji-json-file=${nodePackages.emojione}/lib/node_modules/emojione/emoji.json"
   ];
 
   buildInputs = [
     python3 pygobject3
     intltool isocodes pkgconfig
     gtk2 gtk3 dconf
+    json_glib
     dbus libnotify gobjectIntrospection wayland
   ];
 
@@ -64,6 +67,9 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  doInstallCheck = true;
+  installCheckPhase = "$out/bin/ibus version";
+
   meta = with stdenv.lib; {
     homepage = https://github.com/ibus/ibus;
     description = "Intelligent Input Bus for Linux / Unix OS";
