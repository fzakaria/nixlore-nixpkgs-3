From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/40] gnome3.gnome-dictionary: Rely on XML_CATALOG_FILES variable
Date: Thu, 14 Sep 2017 19:57:01 +0000
Message-ID: <29392.patch.7bd84953700e@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392/commits/7bd84953700e9eca107f90370ab437834438ad8d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome-3/core/gnome-dictionary/default.nix        | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/desktops/gnome-3/core/gnome-dictionary/default.nix b/pkgs/desktops/gnome-3/core/gnome-dictionary/default.nix
index da28d6382624..72d1602eee45 100644
--- a/pkgs/desktops/gnome-3/core/gnome-dictionary/default.nix
+++ b/pkgs/desktops/gnome-3/core/gnome-dictionary/default.nix
@@ -11,19 +11,9 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [ gnome3.defaultIconTheme ];
 
   nativeBuildInputs = [ meson ninja pkgconfig wrapGAppsHook libxml2 gettext itstool
-                        desktop_file_utils appstream-glib libxslt docbook_xsl ];
+                        desktop_file_utils appstream-glib libxslt docbook_xsl docbook_xml_dtd_43];
   buildInputs = [ gtk glib gnome3.gsettings_desktop_schemas ];
 
-  postPatch = ''
-    substituteInPlace data/meson.build --replace \
-      "http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl" \
-      "${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"
-
-    substituteInPlace data/gnome-dictionary.xml --replace \
-      http://www.oasis-open.org/docbook/xml/4.3/docbookx.dtd \
-      ${docbook_xml_dtd_43}/xml/dtd/docbook/docbookx.dtd
-  '';
-
   checkPhase = "meson test";
 
   meta = with stdenv.lib; {
