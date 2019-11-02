From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gcab: add devdoc
Date: Sat, 02 Nov 2019 04:18:14 +0000
Message-ID: <72525.patch.40d77f8f0170@nixpkgs.nixlore.dev>
In-Reply-To: <72525@nixpkgs.nixlore.dev>
References: <72525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72525/commits/40d77f8f0170f7b89de50fa1e317b21b36c79dff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gcab/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gcab/default.nix b/pkgs/development/libraries/gcab/default.nix
index bc8cb72f21ce..3242a04b2041 100644
--- a/pkgs/development/libraries/gcab/default.nix
+++ b/pkgs/development/libraries/gcab/default.nix
@@ -2,6 +2,9 @@
 , fetchurl
 , gettext
 , gobject-introspection
+, gtk-doc
+, docbook_xsl
+, docbook_xml_dtd_43
 , pkgconfig
 , meson
 , ninja
@@ -16,7 +19,7 @@ stdenv.mkDerivation rec {
   pname = "gcab";
   version = "1.2";
 
-  outputs = [ "bin" "out" "dev" ];
+  outputs = [ "bin" "out" "dev" "devdoc" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
@@ -31,6 +34,9 @@ stdenv.mkDerivation rec {
     vala
     gettext
     gobject-introspection
+    gtk-doc
+    docbook_xsl
+    docbook_xml_dtd_43
   ];
 
   buildInputs = [
@@ -39,7 +45,6 @@ stdenv.mkDerivation rec {
   ];
 
   mesonFlags = [
-    "-Ddocs=false"
     "-Dtests=false"
   ];
 
