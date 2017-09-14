From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/40] gnome3.gnome_shell: Rely on XML_CATALOG_FILES variable
Date: Thu, 14 Sep 2017 19:57:03 +0000
Message-ID: <29392.patch.e51c2a5d4536@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392/commits/e51c2a5d453608195e22b2506d466cd1ca295476
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/core/gnome-shell/default.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/desktops/gnome-3/core/gnome-shell/default.nix b/pkgs/desktops/gnome-3/core/gnome-shell/default.nix
index ca660ad4a8a9..0a94c52d9e32 100644
--- a/pkgs/desktops/gnome-3/core/gnome-shell/default.nix
+++ b/pkgs/desktops/gnome-3/core/gnome-shell/default.nix
@@ -19,7 +19,7 @@ in stdenv.mkDerivation rec {
 
   LANG = "en_US.UTF-8";
 
-  nativeBuildInputs = [ meson ninja gettext docbook_xsl docbook_xsl_ns perl wrapGAppsHook glibcLocales ];
+  nativeBuildInputs = [ meson ninja gettext docbook_xsl docbook_xsl_ns docbook_xml_dtd_42 perl wrapGAppsHook glibcLocales ];
   buildInputs = with gnome3;
     [ gsettings_desktop_schemas gnome_keyring gnome-menus glib gcr json_glib accountsservice
       libcroco libsecret pkgconfig libsoup polkit gdk_pixbuf
@@ -44,16 +44,6 @@ in stdenv.mkDerivation rec {
     ./fix-paths.patch
   ];
 
-  postPatch = ''
-    substituteInPlace man/meson.build --replace \
-      "http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl" \
-      "${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"
-
-    substituteInPlace man/gnome-shell.xml --replace \
-      http://www.oasis-open.org/docbook/xml/4.2/docbookx.dtd \
-      ${docbook_xml_dtd_42}/xml/dtd/docbook/docbookx.dtd
-  '';
-
   preBuild = ''
     # meson setup-hook changes the directory so the files are located one level up
     patchShebangs ../src/data-to-c.pl
