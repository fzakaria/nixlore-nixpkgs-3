From: "Frank Lanitz" <frank@frank.uvena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Geany: Support Gtk2 and Gtk3
Date: Fri, 04 Jan 2019 16:46:38 +0000
Message-ID: <53409.patch.81e28b99aa6f@nixpkgs.nixlore.dev>
In-Reply-To: <53409@nixpkgs.nixlore.dev>
References: <53409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53409/commits/81e28b99aa6fd0fb8f9b7bf370517ba15dcf1818
X-GitHub-Login: frlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep GTK2 as default allowing building of Geany with GTK3
---
 pkgs/applications/editors/geany/default.nix | 15 ++++++++++++---
 pkgs/top-level/all-packages.nix             |  2 +-
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/geany/default.nix b/pkgs/applications/editors/geany/default.nix
index caead872eb27..834402c5707f 100644
--- a/pkgs/applications/editors/geany/default.nix
+++ b/pkgs/applications/editors/geany/default.nix
@@ -1,4 +1,13 @@
-{ stdenv, fetchurl, gtk2, which, pkgconfig, intltool, file, libintl, hicolor-icon-theme }:
+{ stdenv
+, gtk
+, fetchurl
+, which
+, pkgconfig
+, intltool
+, file
+, libintl
+, hicolor-icon-theme
+}:
 
 with stdenv.lib;
 
@@ -15,7 +24,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkgconfig intltool libintl ];
-  buildInputs = [ gtk2 which file hicolor-icon-theme ];
+  buildInputs = [ gtk which file hicolor-icon-theme ];
 
   doCheck = true;
 
@@ -29,7 +38,7 @@ stdenv.mkDerivation rec {
       Geany is a small and lightweight Integrated Development Environment.
       It was developed to provide a small and fast IDE, which has only a few dependencies from other packages.
       Another goal was to be as independent as possible from a special Desktop Environment like KDE or GNOME.
-      Geany only requires the GTK2 runtime libraries.
+      Geany only requires the GTK2/GTK3 runtime libraries.
       Some basic features of Geany:
       - Syntax highlighting
       - Code folding
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c8b53ffc84f..b4d1b477f752 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17004,7 +17004,7 @@ in
 
   gcal = callPackage ../applications/misc/gcal { };
 
-  geany = callPackage ../applications/editors/geany { };
+  geany = callPackage ../applications/editors/geany { gtk=gtk2; };
   geany-with-vte = callPackage ../applications/editors/geany/with-vte.nix { };
 
   ghostwriter = libsForQt5.callPackage ../applications/editors/ghostwriter { };
