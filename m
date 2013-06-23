From: "Song Wenwu" <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kmplayer: minor fixes
Date: Sun, 23 Jun 2013 06:55:27 +0000
Message-ID: <669.patch.f305fe1c02b2@nixpkgs.nixlore.dev>
In-Reply-To: <669@nixpkgs.nixlore.dev>
References: <669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/669/commits/f305fe1c02b223463af9263a9800fc6b606527db
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrap mplayer into PATH
Remove unneeded dependency on gtk
---
 pkgs/applications/video/kmplayer/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/kmplayer/default.nix b/pkgs/applications/video/kmplayer/default.nix
index 5f6c2259d1cb..553b86a3801e 100644
--- a/pkgs/applications/video/kmplayer/default.nix
+++ b/pkgs/applications/video/kmplayer/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, cmake, pkgconfig, gettext
-, kdelibs, gtk
+{ stdenv, fetchurl, cmake, pkgconfig, gettext, makeWrapper
+, kdelibs, cairo, dbus_glib, mplayer
 }:
 
 stdenv.mkDerivation {
@@ -11,9 +11,14 @@ stdenv.mkDerivation {
   };
 
   buildInputs = [
-    cmake gettext pkgconfig kdelibs gtk
+    cmake gettext pkgconfig makeWrapper
+    kdelibs cairo dbus_glib
   ];
 
+  postInstall = ''
+    wrapProgram $out/bin/kmplayer --suffix PATH : ${mplayer}/bin
+  '';
+
   meta = {
     description = "MPlayer front-end for KDE";
     license = "GPL";
