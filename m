From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome3.gnome-color-manager: 3.32.0 -> 3.36.0
Date: Wed, 08 Apr 2020 16:20:49 +0000
Message-ID: <84734.patch.5bc9317a9398@nixpkgs.nixlore.dev>
In-Reply-To: <84734@nixpkgs.nixlore.dev>
References: <84734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84734/commits/5bc9317a9398265b69e3b563f214c20f0d98269c
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes calibration tool https://gitlab.gnome.org/GNOME/gnome-color-manager/commit/5a1bf35e30ff689c727222fae1f31b0d4be4ae9d
---
 .../core/gnome-color-manager/default.nix      | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/desktops/gnome-3/core/gnome-color-manager/default.nix b/pkgs/desktops/gnome-3/core/gnome-color-manager/default.nix
index 69655e2364d3..43eecf87782b 100644
--- a/pkgs/desktops/gnome-3/core/gnome-color-manager/default.nix
+++ b/pkgs/desktops/gnome-3/core/gnome-color-manager/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , fetchurl
+, fetchpatch
 , meson
 , ninja
 , pkgconfig
@@ -9,25 +10,27 @@
 , gnome3
 , glib
 , gtk3
-, libexif
-, libtiff
 , colord
-, colord-gtk
-, libcanberra-gtk3
 , lcms2
-, vte
-, exiv2
 }:
 
 stdenv.mkDerivation rec {
   pname = "gnome-color-manager";
-  version = "3.32.0";
+  version = "3.36.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "1vpxa2zjz3lkq9ldjg0fl65db9s6b4kcs8nyaqfz3jygma7ifg3w";
+    sha256 = "nduea2Ry4RmAE4H5CQUzLsHUJYmBchu6gxyiRs6zrTs=";
   };
 
+  patches = [
+    # Drop forgotten include
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gnome-color-manager/commit/66aea36411477f284fa8a379b3bde282385d281c.patch";
+      sha256 = "m44XfVPGZV9kgm/vIvF9SbsilXNKl2ZwE8SwrhAbU1A=";
+    })
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
@@ -40,14 +43,8 @@ stdenv.mkDerivation rec {
   buildInputs = [
     glib
     gtk3
-    libexif
-    libtiff
     colord
-    colord-gtk
-    libcanberra-gtk3
     lcms2
-    vte
-    exiv2
   ];
 
   passthru = {
