From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pango: CVE-2019-1010238
Date: Wed, 31 Jul 2019 16:30:06 +0000
Message-ID: <65672.patch.a22060734c3a@nixpkgs.nixlore.dev>
In-Reply-To: <65672@nixpkgs.nixlore.dev>
References: <65672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65672/commits/a22060734c3a310811fb3e8555feee36836facb7
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #65650

(cherry picked from commit 0edd264337271a5b60b3c68f3bca45fa8d6859aa)
---
 pkgs/development/libraries/pango/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index 7b1d69ed42b0..0f028ded3498 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, pkgconfig, libXft, cairo, harfbuzz
-, libintl, gobject-introspection, darwin, fribidi, gnome3
+, libintl, gobject-introspection, darwin, fribidi, gnome3, fetchpatch
 , gtk-doc, docbook_xsl, docbook_xml_dtd_43, makeFontsConf, freefont_ttf
 }:
 
@@ -16,6 +16,14 @@ in stdenv.mkDerivation rec {
     sha256 = "17bwb7dgbncrfsmchlib03k9n3xaalirb39g3yb43gg8cg6p8aqx";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/pango/commit/490f8979a260c16b1df055eab386345da18a2d54.patch";
+      name = "CVE-2019-1010238.patch";
+      sha256 = "1s0qclbaknkx3dkc3n6mlmx3fnhlr2pkncqjkywprpvahmmypr7k";
+    })
+  ];
+
   outputs = [ "bin" "dev" "out" "devdoc" ];
 
   nativeBuildInputs = [ pkgconfig gobject-introspection gtk-doc docbook_xsl docbook_xml_dtd_43 ];
