From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] messenger-for-desktop: use toplevel gtk2 and gdk_pixbuf
Date: Mon, 28 May 2018 00:32:10 +0000
Message-ID: <41160.patch.6dc5c2e95e57@nixpkgs.nixlore.dev>
In-Reply-To: <41160@nixpkgs.nixlore.dev>
References: <41160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41160/commits/6dc5c2e95e577d2ec857c9be6d3f861d2fe4beae
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/messenger-for-desktop/default.nix    | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/messenger-for-desktop/default.nix b/pkgs/applications/networking/instant-messengers/messenger-for-desktop/default.nix
index c04a18108ba0..5713b618b8d3 100644
--- a/pkgs/applications/networking/instant-messengers/messenger-for-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/messenger-for-desktop/default.nix
@@ -1,6 +1,6 @@
 {
   stdenv, fetchurl, dpkg, alsaLib, atk, cairo, pango, cups, curl, dbus, expat,
-  fontconfig, freetype, glib, gnome3, libnotify, nspr, nss, systemd, xorg
+  fontconfig, freetype, glib, gnome3, gtk2, gdk_pixbuf, libnotify, nspr, nss, systemd, xorg
 }:
 
 with stdenv.lib;
@@ -21,8 +21,8 @@ let
     freetype
     glib
     gnome3.gconf
-    gnome3.gdk_pixbuf
-    gnome3.gtk2
+    gdk_pixbuf
+    gtk2
     pango
     libnotify
     nspr
