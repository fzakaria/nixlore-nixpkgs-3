From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/80] docbook-xsl-ns: Cleanup
Date: Wed, 19 Nov 2014 17:06:47 +0000
Message-ID: <5052.patch.880616c35363@nixpkgs.nixlore.dev>
In-Reply-To: <5052@nixpkgs.nixlore.dev>
References: <5052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5052/commits/880616c353630fabb54ca33f8ef61b6be7274b13
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../stylesheets/xslt/docbook-xsl-ns/default.nix   | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl-ns/default.nix b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl-ns/default.nix
index bfe454a49fe1..36d2cc48c9f0 100644
--- a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl-ns/default.nix
+++ b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl-ns/default.nix
@@ -1,8 +1,8 @@
-{stdenv, fetchurl}:
+{ lib, stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
   name = "docbook-xsl-ns-1.78.1";
-  
+
   src = fetchurl {
     url = "mirror://sourceforge/docbook/${name}.tar.bz2";
     sha256 = "1x3sc0axk9z3i6n0jhlsmzlmb723a4sjgslm9g12by6phirdx3ng";
@@ -12,13 +12,20 @@ stdenv.mkDerivation rec {
 
   installPhase =
     ''
+      dst=$out/share/xml/docbook-xsl-ns
+      mkdir -p $dst
+      rm -rf RELEASE* README* INSTALL TODO NEWS* BUGS install.sh svn* tools log Makefile tests extensions webhelp
+      mv * $dst/
+
+      # Backwards compatibility. Will remove eventually.
       mkdir -p $out/xml/xsl
-      cd ..
-      mv docbook-xsl-ns-* $out/xml/xsl/docbook
+      ln -s $dst $out/xml/xsl/docbook
     '';
 
   meta = {
     homepage = http://wiki.docbook.org/topic/DocBookXslStylesheets;
     description = "XSL stylesheets for transforming DocBook documents into HTML and various other formats";
+    maintainers = [ lib.maintainers.eelco ];
+    platforms = lib.platforms.all;
   };
 }
