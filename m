From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xmlcopyeditor: fixup
Date: Sat, 07 Apr 2018 11:12:01 +0000
Message-ID: <38545.patch.fa69f5582369@nixpkgs.nixlore.dev>
In-Reply-To: <38545@nixpkgs.nixlore.dev>
References: <38545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38545/commits/fa69f55823696331e07799fa434f37b9f4cbd05a
X-GitHub-Login: candeira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/xmlcopyeditor/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/xmlcopyeditor/default.nix b/pkgs/applications/editors/xmlcopyeditor/default.nix
index 31c7e004594d..229e37d0080a 100644
--- a/pkgs/applications/editors/xmlcopyeditor/default.nix
+++ b/pkgs/applications/editors/xmlcopyeditor/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgs, aspell, boost, expat, expect, intltool, libxml, libxslt, pcre, xercesc, wxwidgets }:
+{ stdenv, fetchurl, aspell, boost, expat, expect, intltool, libxml2, libxslt, pcre, wxGTK, xercesc }:
 
 stdenv.mkDerivation rec {
   name = "xmlcopyeditor-${version}";
@@ -6,16 +6,17 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     name = "${name}.tar.gz";
-    url = "https://sourceforge.net/projects/xml-copy-editor/files/xmlcopyeditor-linux/${version}/${name}.tar.gz/download";
+    url = "mirror://sourceforge/xml-copy-editor/${name}.tar.gz";
     sha256 = "0bwxn89600jbrkvlwyawgc0c0qqxpl453mbgcb9qbbxl8984ns4v";
   };
 
-  buildInputs = [ aspell boost expat expect intltool libxml libxslt pcre xercesc wxwidgets ];
+  patches = [ ./xmlcopyeditor.patch ];
+  CPLUS_INCLUDE_PATH = "${libxml2.dev}/include/libxml2";
 
-  C_INCLUDE_PATH = "${pkgs.libxml2.dev}/include/libxml2";
-  CPLUS_INCLUDE_PATH = "${pkgs.libxml2.dev}/include/libxml2";
+  nativeBuildInputs = [ intltool ];
+  buildInputs = [ aspell boost expat libxml2 libxslt pcre wxGTK xercesc ];
 
-  patches = [ ./xmlcopyeditor.patch ];
+  enableParallelBuilding = true;
 
   meta = with stdenv.lib; {
     description = "A fast, free, validating XML editor";
