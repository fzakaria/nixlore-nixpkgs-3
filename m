From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] docbook2x: cleanup
Date: Wed, 22 Nov 2017 22:23:09 +0000
Message-ID: <31952.patch.9d2e3c4b3681@nixpkgs.nixlore.dev>
In-Reply-To: <31952@nixpkgs.nixlore.dev>
References: <31952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31952/commits/9d2e3c4b3681ad230f1b7fd586bab9c626327621
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix mixed indentation, use lib.makePerlPath and rely on findXMLCatalogs
for cleaner post-install script.
---
 pkgs/tools/typesetting/docbook2x/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/typesetting/docbook2x/default.nix b/pkgs/tools/typesetting/docbook2x/default.nix
index 5309e4555b49..9d4cd7c7ae1f 100644
--- a/pkgs/tools/typesetting/docbook2x/default.nix
+++ b/pkgs/tools/typesetting/docbook2x/default.nix
@@ -1,7 +1,6 @@
 { fetchurl, stdenv, texinfo, perlPackages
 , groff, libxml2, libxslt, gnused, libiconv, opensp
-, docbook_xml_dtd_43
-, makeWrapper }:
+, docbook_xml_dtd_43, makeWrapper }:
 
 stdenv.mkDerivation rec {
   name = "docbook2X-0.8.8";
@@ -15,7 +14,8 @@ stdenv.mkDerivation rec {
   # writes its output to stdout instead of creating a file.
   patches = [ ./db2x_texixml-to-stdout.patch ];
 
-  buildInputs = [ texinfo groff libxml2 libxslt makeWrapper opensp libiconv ]
+  nativeBuildInputs = [ docbook_xml_dtd_43 makeWrapper ];
+  buildInputs = [ texinfo groff libxml2 libxslt opensp libiconv ]
     ++ (with perlPackages; [ perl XMLSAX XMLParser XMLNamespaceSupport ]);
 
   postConfigure = ''
@@ -28,6 +28,11 @@ stdenv.mkDerivation rec {
   doCheck = false; # fails a lot of tests
 
   postInstall = ''
+    # add our own catalogs
+    for i in $(find $out/share/docbook2X -name catalog.xml); do
+        XML_CATALOG_FILES+=" $i"
+    done
+
     perlPrograms="db2x_manxml db2x_texixml db2x_xsltproc
                   docbook2man docbook2texi";
     for i in $perlPrograms
@@ -36,8 +41,7 @@ stdenv.mkDerivation rec {
       # spaces below by inserting escaped backslashes.
       wrapProgram $out/bin/$i \
         --prefix PERL5LIB : ${with perlPackages; makeFullPerlPath [XMLSAX XMLParser XMLNamespaceSupport]} \
-        --prefix XML_CATALOG_FILES "\ " \
-        "$out/share/docbook2X/dtd/catalog.xml\ $out/share/docbook2X/xslt/catalog.xml\ ${docbook_xml_dtd_43}/xml/dtd/docbook/catalog.xml"
+        --prefix XML_CATALOG_FILES " " "$XML_CATALOG_FILES"
     done
 
     wrapProgram $out/bin/sgml2xml-isoent --prefix PATH : \
