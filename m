From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] php74: init at 7.4.0
Date: Tue, 19 Nov 2019 11:48:02 +0000
Message-ID: <73151.rc347878640@nixpkgs.nixlore.dev>
In-Reply-To: <73151.rc347748862@nixpkgs.nixlore.dev>
References: <73151@nixpkgs.nixlore.dev> <73151.rc347748862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73151#discussion_r347878640
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -227,7 +246,10 @@ let
>        '';
>  
>        src = fetchurl {
> -        url = "https://www.php.net/distributions/php-${version}.tar.bz2";
> +        urls = [
> +          "https://www.php.net/distributions/php-${version}.tar.bz2"
> +          "https://downloads.php.net/~derick/php-${version}.tar.bz2"

Checking this method:
```
diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 5125ba0b0ea..cc310e22ab7 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -1,5 +1,5 @@
 # pcre functionality is tested in nixos/tests/php-pcre.nix
-{ config, lib, stdenv, fetchFromGitHub, autoconf, bison, libtool, pkgconfig, re2c
+{ config, lib, stdenv, fetchurl, fetchFromGitHub, autoconf, bison, libtool, pkgconfig, re2c
 , libmysqlclient, libxml2, readline, zlib, curl, postgresql, gettext
 , openssl, pcre, pcre2, sqlite
 , libxslt, libmcrypt, bzip2, icu, openldap, cyrus_sasl, libmhash, unixODBC
@@ -68,6 +68,10 @@ let
     let
       mysqlBuildInputs = optional (!mysqlndSupport) libmysqlclient;
       libmcrypt' = libmcrypt.override { disablePosixThreads = true; };
+      pear-nozlib = fetchurl {
+        url = "https://pear.php.net/install-pear-nozlib.phar";
+        sha256 = "19jizza0h7xxnnnw8wpsw6qr62yab9vzhd6qac7dlgwdw6vv5kka";
+      };
     in stdenv.mkDerivation {

       inherit version;
@@ -232,6 +236,10 @@ let
         ./buildconf --force
       '';

+      preInstall = ''
+        cp ${pear-nozlib} $TMPDIR/source/pear/install-pear-nozlib.phar
+      '';
+
       postInstall = ''
         test -d $out/etc || mkdir $out/etc
         cp php.ini-production $out/etc/php.ini

```
