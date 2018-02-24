From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequeler: init at 0.5.3
Date: Sat, 24 Feb 2018 15:29:42 +0000
Message-ID: <35472.rc170424003@nixpkgs.nixlore.dev>
In-Reply-To: <35472.patch.6461f2302d21@nixpkgs.nixlore.dev>
References: <35472@nixpkgs.nixlore.dev> <35472.patch.6461f2302d21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35472#discussion_r170424003
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/libgda/default.nix b/pkgs/desktops/gnome-3/misc/libgda/default.nix
> @@ -11,16 +17,23 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> -  configureFlags = [
> -    "--enable-gi-system-install=no"
> +  NIX_CFLAGS_COMPILE = stdenv.lib.optionals mysqlSupport [

In my packaging, MySQL works for me even without  `NIX_CFLAGS_COMPILE`. My lazy attempt without conditionals:

```patch
--- a/pkgs/desktops/gnome-3/misc/libgda/default.nix
+++ b/pkgs/desktops/gnome-3/misc/libgda/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, fetchpatch, pkgconfig, intltool, itstool, libxml2, gtk3, openssl }:
+{ stdenv, fetchurl, fetchpatch, pkgconfig, intltool, itstool, libxml2, gtk3, openssl, postgresql, mysql }:
 
 stdenv.mkDerivation rec {
   inherit (import ./src.nix fetchurl) name src;
@@ -20,7 +20,7 @@
   hardeningDisable = [ "format" ];
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ intltool itstool libxml2 gtk3 openssl ];
+  buildInputs = [ intltool itstool libxml2 gtk3 openssl postgresql mysql.connector-c ];
 
   meta = with stdenv.lib; {
     description = "Database access library";
```
