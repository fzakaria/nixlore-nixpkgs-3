From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pango: fetchpatch instead :)
Date: Wed, 02 Jan 2019 07:28:40 +0000
Message-ID: <53181.patch.08f09bda33b4@nixpkgs.nixlore.dev>
In-Reply-To: <53181@nixpkgs.nixlore.dev>
References: <53181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53181/commits/08f09bda33b4a60db22cb26c3ed25baa2219ff1c
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pango/default.nix  |  8 +++++--
 .../libraries/pango/gobject-linking.patch     | 24 -------------------
 2 files changed, 6 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/development/libraries/pango/gobject-linking.patch

diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index 938c183284c8..e54352bcb9e5 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, libXft, cairo, harfbuzz
+{ stdenv, fetchurl, fetchpatch, pkgconfig, libXft, cairo, harfbuzz
 , libintl, gobject-introspection, darwin, fribidi, gnome3
 , gtk-doc, docbook_xsl, docbook_xml_dtd_43, makeFontsConf, freefont_ttf
 , meson, ninja
@@ -31,7 +31,11 @@ in stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  patches = [ ./gobject-linking.patch ];
+  patches = [ (fetchpatch {
+    name = "fix-gobject-linking.patch";
+    url = https://gitlab.gnome.org/GNOME/pango/commit/d0cb6be7431d1a3c711bd45bcf05b34601604037.patch;
+    sha256 = "1cqhy4xbwx3ad7z5d1ks7smf038b9as8c6qy84rml44h0fgiq4m2";
+  }) ];
 
   # Fontconfig error: Cannot load default config file
   FONTCONFIG_FILE = makeFontsConf {
diff --git a/pkgs/development/libraries/pango/gobject-linking.patch b/pkgs/development/libraries/pango/gobject-linking.patch
deleted file mode 100644
index 9da7a3ebbd62..000000000000
--- a/pkgs/development/libraries/pango/gobject-linking.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From d0cb6be7431d1a3c711bd45bcf05b34601604037 Mon Sep 17 00:00:00 2001
-From: Tom Schoonjans <tom.schoonjans@diamond.ac.uk>
-Date: Wed, 19 Dec 2018 06:54:41 +0000
-Subject: [PATCH] pango.pc: Make gobject-2.0 a non-private requirement
-
----
- pango/meson.build | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/pango/meson.build b/pango/meson.build
-index 099aed89..9dd02bdc 100644
---- a/pango/meson.build
-+++ b/pango/meson.build
-@@ -159,6 +159,7 @@ pkgconfig.generate(libpango,
-   name: 'Pango',
-   description: 'Internationalized text handling',
-   version: meson.project_version(),
-+  requires: ['gobject-2.0'],
-   filebase: 'pango',
-   subdirs: pango_api_name,
-   install_dir: join_paths(pango_libdir, 'pkgconfig'),
--- 
-2.20.1
-
