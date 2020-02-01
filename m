From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sphinxsearch needs expat for xmlpipe2 support
Date: Sat, 01 Feb 2020 15:50:12 +0000
Message-ID: <70076.c581042417@nixpkgs.nixlore.dev>
In-Reply-To: <70076@nixpkgs.nixlore.dev>
References: <70076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70076#issuecomment-581042417
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that it also doesn't support MySQL. Here's a patch which solves both problems, though expat probably belongs to buildInputs:
```
--- default.nix~	1970-01-01 00:00:01.000000000 +0000
+++ default.nix	2020-01-31 23:18:35.840418572 +0000
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig,
+{ stdenv, fetchurl, pkgconfig, expat, mariadb, zlib, openssl,
   version ? "2.2.11",
   mainSrc ? fetchurl {
     url = "http://sphinxsearch.com/files/sphinx-${version}-release.tar.gz";
@@ -12,12 +12,17 @@
 
   configureFlags = [
     "--program-prefix=sphinxsearch-"
-    "--without-mysql"
+    "--with-mysql=${mariadb}/"
+    "--with-libexpat"
     "--enable-id64"
   ];
 
   nativeBuildInputs = [
-    pkgconfig
+    pkgconfig expat
+  ];
+
+  buildInputs = [
+    mariadb zlib openssl
   ];
 
   meta = {
```
