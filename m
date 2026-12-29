From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] gnome-music: 50.0 -> 51.0
Date: Tue, 29 Dec 2026 22:18:21 +0000
Message-ID: <609170.patch.b3d0027eed01@nixpkgs.nixlore.dev>
In-Reply-To: <609170@nixpkgs.nixlore.dev>
References: <609170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609170/commits/b3d0027eed01412683c06fe4c0db5f7a011f98b1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-music/-/compare/50.0...51.0

(cherry picked from commit cd107e157bbc694fbe1e32aaf18e29d332114107)
---
 pkgs/by-name/gn/gnome-music/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-music/package.nix b/pkgs/by-name/gn/gnome-music/package.nix
index 6739ce231ddb..bd9800c13212 100644
--- a/pkgs/by-name/gn/gnome-music/package.nix
+++ b/pkgs/by-name/gn/gnome-music/package.nix
@@ -4,7 +4,6 @@
   ninja,
   gettext,
   fetchurl,
-  gdk-pixbuf,
   tinysparql,
   libxml2,
   python3,
@@ -27,17 +26,21 @@
   libsoup_3,
   libadwaita,
   gsettings-desktop-schemas,
+  blueprint-compiler,
+  glycin-loaders,
+  libglycin,
+  libglycin-gtk4,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "gnome-music";
-  version = "50.0";
+  version = "51.0";
 
   pyproject = false;
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-music/${lib.versions.major finalAttrs.version}/gnome-music-${finalAttrs.version}.tar.xz";
-    hash = "sha256-xyiQyn5YCc7+uHawEZn4sZcUa1wl6dV0UwGihMDzzao=";
+    hash = "sha256-PcCU2N6HvF73TUX6rzgeZ2yw0zAm20cFI5JLGeyMYE4=";
   };
 
   nativeBuildInputs = [
@@ -51,6 +54,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     desktop-file-utils
     appstream-glib
     gobject-introspection
+    blueprint-compiler
   ];
 
   buildInputs = [
@@ -58,8 +62,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     pango
     glib
     libmediaart
+    glycin-loaders
     gnome-online-accounts
-    gdk-pixbuf
+    libglycin
+    libglycin.setupHook
+    libglycin-gtk4
     python3
     grilo
     grilo-plugins
