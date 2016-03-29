From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/35] (todo) gnome-maps: remove libsoup patch
Date: Tue, 29 Mar 2016 08:34:03 +0000
Message-ID: <14290.patch.e5cde2dfad30@nixpkgs.nixlore.dev>
In-Reply-To: <14290@nixpkgs.nixlore.dev>
References: <14290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14290/commits/e5cde2dfad30376a5a13480f06606939d3fa8afd
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch breaks the build and I have the impression it is not
necessary anymore. I should check.
---
 pkgs/desktops/gnome-3/3.20/apps/gnome-maps/default.nix |  2 --
 pkgs/desktops/gnome-3/3.20/apps/gnome-maps/soup.patch  | 10 ----------
 2 files changed, 12 deletions(-)
 delete mode 100644 pkgs/desktops/gnome-3/3.20/apps/gnome-maps/soup.patch

diff --git a/pkgs/desktops/gnome-3/3.20/apps/gnome-maps/default.nix b/pkgs/desktops/gnome-3/3.20/apps/gnome-maps/default.nix
index b9aac0539ae5..7e35ac9094eb 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/gnome-maps/default.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/gnome-maps/default.nix
@@ -13,8 +13,6 @@ stdenv.mkDerivation rec {
                   gdk_pixbuf librsvg autoreconfHook
                   gnome3.gnome_online_accounts gnome3.defaultIconTheme ];
 
-  patches = [ ./soup.patch ];
-
   meta = with stdenv.lib; {
     homepage = https://wiki.gnome.org/Apps/Maps;
     description = "A map application for GNOME 3";
diff --git a/pkgs/desktops/gnome-3/3.20/apps/gnome-maps/soup.patch b/pkgs/desktops/gnome-3/3.20/apps/gnome-maps/soup.patch
deleted file mode 100644
index e7e86ba76c75..000000000000
--- a/pkgs/desktops/gnome-3/3.20/apps/gnome-maps/soup.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- gnome-maps-3.18.0/configure.ac.orig	2015-09-24 18:38:31.912498368 +0200
-+++ gnome-maps-3.18.0/configure.ac	2015-09-24 18:38:40.783320413 +0200
-@@ -50,6 +50,7 @@
-     folks                        >= $FOLKS_MIN_VERSION
-     geocode-glib-1.0             >= $GEOCODE_MIN_VERSION
-     champlain-0.12               >= $CHAMPLAIN_MIN_VERSION
-+    libsoup-2.4
- ])
- AC_SUBST(GNOME_MAPS_LIB_CFLAGS)
- AC_SUBST(GNOME_MAPS_LIB_LIBS)
