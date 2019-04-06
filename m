From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnome3.gitg: cleanup
Date: Sat, 06 Apr 2019 21:48:04 +0000
Message-ID: <59087.patch.44a40a02cbb6@nixpkgs.nixlore.dev>
In-Reply-To: <59087@nixpkgs.nixlore.dev>
References: <59087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59087/commits/44a40a02cbb62331c6ac82bc046624f1d1cd6e20
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/misc/gitg/default.nix | 66 ++++++++++++++++-----
 1 file changed, 52 insertions(+), 14 deletions(-)

diff --git a/pkgs/desktops/gnome-3/misc/gitg/default.nix b/pkgs/desktops/gnome-3/misc/gitg/default.nix
index 5a691b89bc09..803465f62bb5 100644
--- a/pkgs/desktops/gnome-3/misc/gitg/default.nix
+++ b/pkgs/desktops/gnome-3/misc/gitg/default.nix
@@ -1,22 +1,42 @@
-{ stdenv, fetchurl, fetchpatch, vala, intltool, pkgconfig, gtk3, glib
-, json-glib, wrapGAppsHook, libpeas, bash, gobject-introspection
-, libsoup, gtksourceview, gsettings-desktop-schemas, adwaita-icon-theme
-, gnome3, gtkspell3, shared-mime-info, libgee, libgit2-glib, libsecret
-, meson, ninja, python3
- }:
+{ stdenv
+, fetchurl
+, fetchpatch
+, vala
+, intltool
+, pkgconfig
+, gtk3
+, glib
+, json-glib
+, wrapGAppsHook
+, libpeas
+, bash
+, gobject-introspection
+, libsoup
+, gtksourceview
+, gsettings-desktop-schemas
+, adwaita-icon-theme
+, gnome3
+, gtkspell3
+, shared-mime-info
+, libgee
+, libgit2-glib
+, libsecret
+, meson
+, ninja
+, python3
+}:
 
-let
+stdenv.mkDerivation rec {
   pname = "gitg";
   version = "3.30.1";
-in stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${name}.tar.xz";
+    url = "mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
     sha256 = "1fz8q1aiql6k740savdjh0vzbyhcflgf94cfdhvzcrrvm929n2ss";
   };
 
   patches = [
+    # Fix build with latest libgit2-glib
     (fetchpatch {
       url = https://gitlab.gnome.org/GNOME/gitg/commit/42bceea265f53fe7fd4a41037b936deed975fc6c.patch;
       sha256 = "1xq245rsi1bi66lswk33pdiazfaagxf77836ds5q73900rx4r7fw";
@@ -36,12 +56,30 @@ in stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   buildInputs = [
-    gtk3 glib json-glib libgee libpeas libsoup
-    libgit2-glib gtkspell3 gtksourceview gsettings-desktop-schemas
-    libsecret gobject-introspection adwaita-icon-theme
+    adwaita-icon-theme
+    glib
+    gsettings-desktop-schemas
+    gtk3
+    gtksourceview
+    gtkspell3
+    json-glib
+    libgee
+    libgit2-glib
+    libpeas
+    libsecret
+    libsoup
   ];
 
-  nativeBuildInputs = [ meson ninja python3 vala wrapGAppsHook intltool pkgconfig ];
+  nativeBuildInputs = [
+    gobject-introspection
+    intltool
+    meson
+    ninja
+    pkgconfig
+    python3
+    vala
+    wrapGAppsHook
+  ];
 
   preFixup = ''
     gappsWrapperArgs+=(
