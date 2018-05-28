From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] messenger-for-desktop: gnome2 cleanup
Date: Mon, 28 May 2018 00:32:09 +0000
Message-ID: <41160.patch.b41ce5046f99@nixpkgs.nixlore.dev>
In-Reply-To: <41160@nixpkgs.nixlore.dev>
References: <41160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41160/commits/b41ce5046f991ffb7dc0fecc5d28bfd3321c0d75
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../messenger-for-desktop/default.nix                | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/messenger-for-desktop/default.nix b/pkgs/applications/networking/instant-messengers/messenger-for-desktop/default.nix
index 37a3746669b1..c04a18108ba0 100644
--- a/pkgs/applications/networking/instant-messengers/messenger-for-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/messenger-for-desktop/default.nix
@@ -1,6 +1,6 @@
 {
-  stdenv, fetchurl, dpkg, alsaLib, atk, cairo, cups, curl, dbus, expat,
-  fontconfig, freetype, glib, gnome2, libnotify, nspr, nss, systemd, xorg
+  stdenv, fetchurl, dpkg, alsaLib, atk, cairo, pango, cups, curl, dbus, expat,
+  fontconfig, freetype, glib, gnome3, libnotify, nspr, nss, systemd, xorg
 }:
 
 with stdenv.lib;
@@ -20,10 +20,10 @@ let
     fontconfig
     freetype
     glib
-    gnome2.GConf
-    gnome2.gdk_pixbuf
-    gnome2.gtk
-    gnome2.pango
+    gnome3.gconf
+    gnome3.gdk_pixbuf
+    gnome3.gtk2
+    pango
     libnotify
     nspr
     nss
