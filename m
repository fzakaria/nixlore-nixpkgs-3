From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] samba: add needed packages
Date: Fri, 13 Mar 2020 20:45:11 +0000
Message-ID: <82509.patch.4a01c9433b14@nixpkgs.nixlore.dev>
In-Reply-To: <82509@nixpkgs.nixlore.dev>
References: <82509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82509/commits/4a01c9433b1490cf7804ad1837f91e555953f6d1
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/samba/4.x.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index f0902a235e6e..2bb614e652d0 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -2,12 +2,14 @@
 , fetchurl
 , python
 , pkgconfig
+, bison
+, flex
 , perl
 , libxslt
 , docbook_xsl
 , rpcgen
 , fixDarwinDylibNames
-, docbook_xml_dtd_42
+, docbook_xml_dtd_45
 , readline
 , popt
 , libbsd
@@ -20,6 +22,9 @@
 , libunwind
 , systemd
 , jansson
+, libtasn1
+, tdb
+, cmocka
 
 , enableLDAP ? false, openldap
 , enablePrinting ? false, cups
@@ -54,11 +59,14 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkgconfig
+    bison
+    flex
     perl
     perl.pkgs.ParseYapp
     libxslt
     docbook_xsl
-    docbook_xml_dtd_42
+    docbook_xml_dtd_45
+    cmocka
   ] ++ optionals stdenv.isDarwin [
     rpcgen
     fixDarwinDylibNames
@@ -76,6 +84,8 @@ stdenv.mkDerivation rec {
     libunwind
     krb5Full
     gnutls
+    libtasn1
+    tdb
   ] ++ optionals stdenv.isLinux [ liburing systemd ]
     ++ optional enableLDAP openldap
     ++ optional (enablePrinting && stdenv.isLinux) cups
