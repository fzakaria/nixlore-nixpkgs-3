From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnome3.gnome-documents: add no_network option
Date: Tue, 12 Feb 2019 00:03:34 +0000
Message-ID: <55611.patch.29c0233c90fb@nixpkgs.nixlore.dev>
In-Reply-To: <55611@nixpkgs.nixlore.dev>
References: <55611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55611/commits/29c0233c90fbe9c4e991c4e9ec0992c19e00aff2
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome-3/apps/gnome-documents/default.nix  | 14 ++++++++++---
 .../gnome-documents/no-network-option.patch   | 21 +++++++++++++++++++
 2 files changed, 32 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/desktops/gnome-3/apps/gnome-documents/no-network-option.patch

diff --git a/pkgs/desktops/gnome-3/apps/gnome-documents/default.nix b/pkgs/desktops/gnome-3/apps/gnome-documents/default.nix
index 1fac8383bdae..bdfe421bad11 100644
--- a/pkgs/desktops/gnome-3/apps/gnome-documents/default.nix
+++ b/pkgs/desktops/gnome-3/apps/gnome-documents/default.nix
@@ -7,17 +7,20 @@
 , desktop-file-utils, wrapGAppsHook, python3 }:
 
 stdenv.mkDerivation rec {
-  name = "gnome-documents-${version}";
+  pname = "gnome-documents";
   version = "3.30.1";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/gnome-documents/${stdenv.lib.versions.majorMinor version}/${name}.tar.xz";
+    url = "mirror://gnome/sources/gnome-documents/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
     sha256 = "1z8gkfi2wyyd3bbv73rcdzi1gzaaaskabyscmbj51prayiw106b6";
   };
 
   doCheck = true;
 
-  mesonFlags = [ "-Dgetting-started=true" ];
+  mesonFlags = [
+    "-Dgetting_started=true"
+    "-Dno_network=true"
+  ];
 
   nativeBuildInputs = [
     meson ninja pkgconfig gettext itstool libxslt desktop-file-utils docbook_xsl docbook_xml_dtd_42 wrapGAppsHook python3
@@ -31,6 +34,11 @@ stdenv.mkDerivation rec {
     gnome-desktop libzapojit libgepub
   ];
 
+  # Don't try to keep git submodules in sync for build
+  patches = [
+    ./no-network-option.patch
+  ];
+
   postPatch = ''
     chmod +x meson_post_install.py # patchShebangs requires executable file
     patchShebangs meson_post_install.py
diff --git a/pkgs/desktops/gnome-3/apps/gnome-documents/no-network-option.patch b/pkgs/desktops/gnome-3/apps/gnome-documents/no-network-option.patch
new file mode 100644
index 000000000000..2b7fc096abc8
--- /dev/null
+++ b/pkgs/desktops/gnome-3/apps/gnome-documents/no-network-option.patch
@@ -0,0 +1,21 @@
+diff --git a/meson.build b/meson.build
+index 55e12065..895f59d1 100644
+--- a/meson.build
++++ b/meson.build
+@@ -30,7 +30,7 @@ documents_pkglibdir = join_paths(documents_libdir, meson.project_name())
+
+ documents_schemadir = join_paths(documents_datadir, 'glib-2.0', 'schemas')
+
+-if not get_option('buildtype').contains('plain')
++if not get_option('no_network')
+   run_command('git', '-C', meson.source_root(), 'submodule', 'update', '--init', '--recursive')
+ endif
+
+diff --git a/meson_options.txt b/meson_options.txt
+index aa4f389f..55705447 100644
+--- a/meson_options.txt
++++ b/meson_options.txt
+@@ -1,2 +1,3 @@
+ option('documentation', type: 'boolean', value: true, description: 'build documentation')
+ option('getting_started', type: 'boolean', value: false, description: 'build getting started PDFs')
++option('no_network', type: 'boolean', value: false, description: 'build without networking')
