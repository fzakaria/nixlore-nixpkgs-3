From: "Andrew Miloradovsky" <andrew@interpretmath.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk-doc: patch the on-line DocBook XSL paths to the local
Date: Thu, 28 Feb 2019 05:08:26 +0000
Message-ID: <56504.patch.15cf7f52e4fb@nixpkgs.nixlore.dev>
In-Reply-To: <56504@nixpkgs.nixlore.dev>
References: <56504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56504/commits/15cf7f52e4fbb7eb050946469d8674f037b46bc3
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what's done in Guix,
so `gtkdoc-mkhtml` would in no case even try to reach for the Internet.
Also removed `dblatex`,
because it was never enabled and causes circular dependencies if it is.
The `--disable-scrollkeeper` configure flag isn't recognized by now.
And `doCheck` should be left alone, as long as the tests pass.
---
 .../tools/documentation/gtk-doc/default.nix   | 26 ++++++++++++-------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/documentation/gtk-doc/default.nix b/pkgs/development/tools/documentation/gtk-doc/default.nix
index c55b2510e650..793c5fc8ac21 100644
--- a/pkgs/development/tools/documentation/gtk-doc/default.nix
+++ b/pkgs/development/tools/documentation/gtk-doc/default.nix
@@ -1,6 +1,5 @@
 { stdenv, fetchurl, autoreconfHook, pkgconfig, perl, python3, libxml2Python, libxslt, which
 , docbook_xml_dtd_43, docbook_xsl, gnome-doc-utils, gettext, itstool
-, withDblatex ? false, dblatex
 }:
 
 stdenv.mkDerivation rec {
@@ -16,15 +15,23 @@ stdenv.mkDerivation rec {
     passthru.respect_xml_catalog_files_var_patch
   ];
 
+  postPatch = ''
+    substituteInPlace ./gtk-doc.xsl --replace \
+      "http://docbook.sourceforge.net/release/xsl/current/html/chunk.xsl" \
+      "${docbook_xsl}/share/xml/docbook-xsl/html/chunk.xsl" \
+      --replace "xsl:import" "xsl:include"
+    substituteInPlace ./gtk-doc-fo.xsl --replace \
+      "http://docbook.sourceforge.net/release/xsl/current/fo/docbook.xsl" \
+      "${docbook_xsl}/share/xml/docbook-xsl/fo/docbook.xsl" \
+      --replace "xsl:import" "xsl:include"
+  '';  # see also https://gitlab.gnome.org/GNOME/gtk-doc/issues/74
+
   outputDevdoc = "out";
 
   nativeBuildInputs = [ autoreconfHook ];
-  buildInputs =
-    [ pkgconfig perl python3 libxml2Python libxslt docbook_xml_dtd_43 docbook_xsl
-      gnome-doc-utils gettext which itstool
-    ] ++ stdenv.lib.optional withDblatex dblatex;
-
-  configureFlags = [ "--disable-scrollkeeper" ];
+  buildInputs = [ pkgconfig perl python3 libxml2Python libxslt
+                  docbook_xml_dtd_43 docbook_xsl gnome-doc-utils
+                  gettext which itstool ];
 
   # Make six available for binaries, python.withPackages creates a wrapper
   # but scripts are not allowed in shebangs so we link it into sys.path.
@@ -32,8 +39,7 @@ stdenv.mkDerivation rec {
     ln -s ${python3.pkgs.six}/${python3.sitePackages}/* $out/share/gtk-doc/python/
   '';
 
-  doCheck = false; # requires a lot of stuff
-  doInstallCheck = false; # fails
+  doInstallCheck = false;  # `gtkdoc-mkhtml2 --version` fails
 
   passthru = {
     # Consumers are expected to copy the m4 files to their source tree, let them reuse the patch
@@ -44,6 +50,6 @@ stdenv.mkDerivation rec {
     homepage = https://www.gtk.org/gtk-doc;
     description = "Tools to extract documentation embedded in GTK+ and GNOME source code";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ pSub ];
+    maintainers = with maintainers; [ amiloradovsky pSub ];
   };
 }
