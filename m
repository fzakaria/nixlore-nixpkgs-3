From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pango: 1.42.4 -> 1.43.0
Date: Wed, 02 Jan 2019 07:28:39 +0000
Message-ID: <53181.patch.eca35b828332@nixpkgs.nixlore.dev>
In-Reply-To: <53181@nixpkgs.nixlore.dev>
References: <53181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53181/commits/eca35b8283326cae1b20c1428527be337795dcca
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* use meson, fix build (required now)

* Add flag to enable doc building to match
  previous behavior and particularly ensure
  output 'devdoc' is created/used :).

* patch from upstream commit to fix linking
---
 pkgs/development/libraries/pango/default.nix  | 11 ++++++---
 .../libraries/pango/gobject-linking.patch     | 24 +++++++++++++++++++
 2 files changed, 32 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/libraries/pango/gobject-linking.patch

diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index 7b1d69ed42b0..938c183284c8 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -1,24 +1,25 @@
 { stdenv, fetchurl, pkgconfig, libXft, cairo, harfbuzz
 , libintl, gobject-introspection, darwin, fribidi, gnome3
 , gtk-doc, docbook_xsl, docbook_xml_dtd_43, makeFontsConf, freefont_ttf
+, meson, ninja
 }:
 
 with stdenv.lib;
 
 let
   pname = "pango";
-  version = "1.42.4";
+  version = "1.43.0";
 in stdenv.mkDerivation rec {
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${name}.tar.xz";
-    sha256 = "17bwb7dgbncrfsmchlib03k9n3xaalirb39g3yb43gg8cg6p8aqx";
+    sha256 = "1lnxldmv1a12dq5h0dlq5jyzl4w75k76dp8cn360x2ijlm9w5h6j";
   };
 
   outputs = [ "bin" "dev" "out" "devdoc" ];
 
-  nativeBuildInputs = [ pkgconfig gobject-introspection gtk-doc docbook_xsl docbook_xml_dtd_43 ];
+  nativeBuildInputs = [ pkgconfig gobject-introspection gtk-doc docbook_xsl docbook_xml_dtd_43 meson ninja ];
   buildInputs = optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
     Carbon
     CoreGraphics
@@ -26,8 +27,12 @@ in stdenv.mkDerivation rec {
   ]);
   propagatedBuildInputs = [ cairo harfbuzz libXft libintl fribidi ];
 
+  mesonFlags = [ "-Denable_docs=true" ];
+
   enableParallelBuilding = true;
 
+  patches = [ ./gobject-linking.patch ];
+
   # Fontconfig error: Cannot load default config file
   FONTCONFIG_FILE = makeFontsConf {
     fontDirectories = [ freefont_ttf ];
diff --git a/pkgs/development/libraries/pango/gobject-linking.patch b/pkgs/development/libraries/pango/gobject-linking.patch
new file mode 100644
index 000000000000..9da7a3ebbd62
--- /dev/null
+++ b/pkgs/development/libraries/pango/gobject-linking.patch
@@ -0,0 +1,24 @@
+From d0cb6be7431d1a3c711bd45bcf05b34601604037 Mon Sep 17 00:00:00 2001
+From: Tom Schoonjans <tom.schoonjans@diamond.ac.uk>
+Date: Wed, 19 Dec 2018 06:54:41 +0000
+Subject: [PATCH] pango.pc: Make gobject-2.0 a non-private requirement
+
+---
+ pango/meson.build | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/pango/meson.build b/pango/meson.build
+index 099aed89..9dd02bdc 100644
+--- a/pango/meson.build
++++ b/pango/meson.build
+@@ -159,6 +159,7 @@ pkgconfig.generate(libpango,
+   name: 'Pango',
+   description: 'Internationalized text handling',
+   version: meson.project_version(),
++  requires: ['gobject-2.0'],
+   filebase: 'pango',
+   subdirs: pango_api_name,
+   install_dir: join_paths(pango_libdir, 'pkgconfig'),
+-- 
+2.20.1
+
