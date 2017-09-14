From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/40] gnome3.gnome-software: Rely on XML_CATALOG_FILES variable
Date: Thu, 14 Sep 2017 19:57:02 +0000
Message-ID: <29392.patch.85cac43f7f2f@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392/commits/85cac43f7f2f5eecac6b6c350060919c76496b8a
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome-3/core/gnome-software/default.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/desktops/gnome-3/core/gnome-software/default.nix b/pkgs/desktops/gnome-3/core/gnome-software/default.nix
index 3c78d2735e47..8efa427a4c71 100644
--- a/pkgs/desktops/gnome-3/core/gnome-software/default.nix
+++ b/pkgs/desktops/gnome-3/core/gnome-software/default.nix
@@ -5,7 +5,7 @@
 stdenv.mkDerivation rec {
   inherit (import ./src.nix fetchurl) name src;
 
-  nativeBuildInputs = [ pkgconfig meson ninja gettext wrapGAppsHook libxslt
+  nativeBuildInputs = [ pkgconfig meson ninja gettext wrapGAppsHook libxslt docbook_xml_dtd_42
                         valgrind-light docbook_xsl gtk_doc desktop_file_utils ];
   buildInputs = [ gnome3.gtk glib packagekit appstream-glib libsoup
                   gnome3.gsettings_desktop_schemas gnome3.gnome_desktop
@@ -17,16 +17,6 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs meson_post_install.sh
-
-    substituteInPlace src/meson.build --replace \
-      "http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl" \
-      "${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"
-
-    for xml in src/gnome-software.xml src/gnome-software-editor.xml; do
-      substituteInPlace $xml --replace \
-        http://www.oasis-open.org/docbook/xml/4.2/docbookx.dtd \
-        ${docbook_xml_dtd_42}/xml/dtd/docbook/docbookx.dtd
-    done
   '';
 
   mesonFlags = [
