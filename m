From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] apache-httpd: update to version 2.4.2
Date: Mon, 02 Jul 2012 19:59:10 +0000
Message-ID: <33.patch.eb6638b77035@nixpkgs.nixlore.dev>
In-Reply-To: <33@nixpkgs.nixlore.dev>
References: <33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33/commits/eb6638b77035263c502a91a3619647c80e8ad636
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - clean-up expression
 - allow parallel building
 - and add luaSupport flag (which is 'false' by default)
---
 pkgs/servers/http/apache-httpd/default.nix | 48 ++++++++++++----------
 1 file changed, 27 insertions(+), 21 deletions(-)

diff --git a/pkgs/servers/http/apache-httpd/default.nix b/pkgs/servers/http/apache-httpd/default.nix
index 1f5e1ae69bce..043a15a984b4 100644
--- a/pkgs/servers/http/apache-httpd/default.nix
+++ b/pkgs/servers/http/apache-httpd/default.nix
@@ -1,37 +1,42 @@
-{ stdenv, fetchurl, openssl, perl, zlib
-, sslSupport, proxySupport ? true
-, apr, aprutil, pcre
+{ stdenv, fetchurl, perl, zlib, apr, aprutil, pcre
+, proxySupport ? true
+, sslSupport ? true, openssl
 , ldapSupport ? true, openldap
+, libxml2Support ? true, libxml2
+, luaSupport ? false, lua5
 }:
 
-assert sslSupport -> openssl != null;
+let optional       = stdenv.lib.optional;
+    optionalString = stdenv.lib.optionalString;
+in
+
+assert sslSupport -> aprutil.sslSupport && openssl != null;
 assert ldapSupport -> aprutil.ldapSupport && openldap != null;
 
 stdenv.mkDerivation rec {
-  version = "2.2.22";
+  version = "2.4.2";
   name = "apache-httpd-${version}";
 
   src = fetchurl {
     url = "mirror://apache/httpd/httpd-${version}.tar.bz2";
-    sha1 = "766cd0843050a8dfb781e48b976f3ba6ebcf8696";
+    sha1 = "8d391db515edfb6623c0c7c6ce5c1b2e1f7c64c2";
   };
 
-  buildInputs = [perl apr aprutil pcre] ++
-    stdenv.lib.optional sslSupport openssl;
-
-  # An apr-util header file includes an apr header file
-  # through #include "" (quotes)
-  # passing simply CFLAGS did not help, then I go by NIX_CFLAGS_COMPILE
-  NIX_CFLAGS_COMPILE = "-iquote ${apr}/include/apr-1";
+  buildInputs = [perl] ++
+    optional ldapSupport openldap ++	# there is no --with-ldap flag
+    optional libxml2Support libxml2;	# there is --with-libxml2, but it doesn't work
 
   configureFlags = ''
+    --with-apr=${apr}
+    --with-apr-util=${aprutil}
     --with-z=${zlib}
     --with-pcre=${pcre}
+    --disable-maintainer-mode
+    --disable-debugger-mode
     --enable-mods-shared=all
-    --enable-authn-alias
-    ${if proxySupport then "--enable-proxy" else ""}
-    ${if sslSupport then "--enable-ssl --with-ssl=${openssl}" else ""}
-    ${if ldapSupport then "--enable-ldap --enable-authnz-ldap" else ""}
+    ${optionalString proxySupport "--enable-proxy"}
+    ${optionalString sslSupport "--enable-ssl --with-ssl=${openssl}"}
+    ${optionalString luaSupport "--enable-lua --with-lua=${lua5}"}
   '';
 
   postInstall = ''
@@ -39,15 +44,16 @@ stdenv.mkDerivation rec {
     rm -rf $out/manual
   '';
 
+  enableParallelBuilding = true;
+
   passthru = {
-    inherit apr aprutil sslSupport proxySupport;
+    inherit apr aprutil sslSupport proxySupport ldapSupport;
   };
 
   meta = {
     description = "Apache HTTPD, the world's most popular web server";
-    homepage = http://httpd.apache.org/;
-    license = "ASL2.0";
-
+    homepage = "http://httpd.apache.org/";
+    license = stdenv.lib.licenses.asl20;
     platforms = stdenv.lib.platforms.unix;
     maintainers = [ stdenv.lib.maintainers.simons ];
   };
