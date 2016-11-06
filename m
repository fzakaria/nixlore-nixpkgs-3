From: "Tobias Pflug" <tobias.pflug@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dunst: add svg-support patch
Date: Sun, 06 Nov 2016 12:01:29 +0000
Message-ID: <20210.patch.a4349383327a@nixpkgs.nixlore.dev>
In-Reply-To: <20210@nixpkgs.nixlore.dev>
References: <20210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20210/commits/a4349383327a6de4ecd89de48578eff06f2b0708
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/knopwob/dunst/pull/223
---
 pkgs/applications/misc/dunst/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/dunst/default.nix b/pkgs/applications/misc/dunst/default.nix
index 0c51cb132629..221bd3c4bf5e 100644
--- a/pkgs/applications/misc/dunst/default.nix
+++ b/pkgs/applications/misc/dunst/default.nix
@@ -1,7 +1,8 @@
-{ stdenv, fetchFromGitHub
+{ stdenv, fetchFromGitHub, fetchpatch
 , pkgconfig, which, perl
 , cairo, dbus, freetype, gdk_pixbuf, glib, libX11, libXScrnSaver
 , libXext, libXinerama, libnotify, libxdg_basedir, pango, xproto
+, librsvg
 }:
 
 stdenv.mkDerivation rec {
@@ -15,11 +16,17 @@ stdenv.mkDerivation rec {
     sha256 = "102s0rkcdz22hnacsi3dhm7kj3lsw9gnikmh3a7wk862nkvvwjmk";
   };
 
+  patches = [(fetchpatch {
+    name = "add-svg-support.patch";
+    url = "https://github.com/knopwob/dunst/commit/63b11141185d1d07a6d12212257a543e182d250a.patch";
+    sha256 = "0giiaj5zjim7xqcav5ij5gn4x6nnchkllwcx0ln16j0p3vbi4y4x";
+  })];
+
   nativeBuildInputs = [ perl pkgconfig which ];
 
   buildInputs = [
     cairo dbus freetype gdk_pixbuf glib libX11 libXScrnSaver libXext
-    libXinerama libnotify libxdg_basedir pango xproto
+    libXinerama libnotify libxdg_basedir pango xproto librsvg
   ];
 
   outputs = [ "out" "man" ];
