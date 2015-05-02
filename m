From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cppcheck: 1.68 -> 1.69
Date: Sat, 02 May 2015 22:29:01 +0000
Message-ID: <7665.patch.127050d85112@nixpkgs.nixlore.dev>
In-Reply-To: <7665@nixpkgs.nixlore.dev>
References: <7665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7665/commits/127050d851126bebbbd253ed2bebcd6f267754ac
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also update meta and install man page.
---
 .../tools/analysis/cppcheck/default.nix       | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/analysis/cppcheck/default.nix b/pkgs/development/tools/analysis/cppcheck/default.nix
index d94d44836820..53397786dc49 100644
--- a/pkgs/development/tools/analysis/cppcheck/default.nix
+++ b/pkgs/development/tools/analysis/cppcheck/default.nix
@@ -1,29 +1,35 @@
-{ stdenv, fetchurl }:
-
-# TODO: add support for "make man"
+{ stdenv, fetchurl, libxslt, docbook_xsl, docbook_xml_dtd_45 }:
 
 let
   name = "cppcheck";
-  version = "1.68";
+  version = "1.69";
 in
 stdenv.mkDerivation {
   name = "${name}-${version}";
 
   src = fetchurl {
     url = "mirror://sourceforge/${name}/${name}-${version}.tar.bz2";
-    sha256 = "1ca9fdhrrxfyzd6kn67gxbfszp70191cf3ndasrh5jh55ghybmmd";
+    sha256 = "0bjkqy4c6ph6nzparcnbxrdn52i3hiind4jc99v2kvsq281wimab";
   };
 
-  configurePhase = ''
-    makeFlags="PREFIX=$out CFGDIR=$out/cfg"
-  '';
+  buildInputs = [ libxslt docbook_xsl docbook_xml_dtd_45 ];
 
-  postInstall = "cp -r cfg $out/cfg";
+  makeFlags = ''PREFIX=$(out) CFGDIR=$(out)/cfg'';
+
+  postInstall = ''
+    make DB2MAN=${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl man
+    mkdir -p $out/share/man/man1
+    cp cppcheck.1 $out/share/man/man1/cppcheck.1
+  '';
 
   meta = {
-    description = "Check C/C++ code for memory leaks, mismatching allocation-deallocation, buffer overrun and more";
-    homepage = "http://sourceforge.net/apps/mediawiki/cppcheck/";
-    license = "GPL";
+    description = "A static analysis tool for C/C++ code";
+    longDescription = ''
+      Check C/C++ code for memory leaks, mismatching
+      allocation-deallocation, buffer overruns and more.
+    '';
+    homepage = http://cppcheck.sourceforge.net/;
+    license = stdenv.lib.licenses.gpl3Plus;
     platforms = stdenv.lib.platforms.unix;
     maintainers = [ stdenv.lib.maintainers.simons ];
   };
