From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint: added a fork for Lenovo ThinkPad
Date: Wed, 15 May 2019 19:14:52 +0000
Message-ID: <61546.rc284410293@nixpkgs.nixlore.dev>
In-Reply-To: <61546.patch.394b43f1fd8a@nixpkgs.nixlore.dev>
References: <61546@nixpkgs.nixlore.dev> <61546.patch.394b43f1fd8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61546#discussion_r284410293
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint/default.nix b/pkgs/development/libraries/libfprint/default.nix
> @@ -1,14 +1,19 @@
> -{ stdenv, fetchurl, pkgconfig, meson, ninja, libusb, pixman, glib, nss, gtk3
> +{ thinkpad ? false, stdenv, fetchurl, pkgconfig, meson, ninja, libusb, pixman, glib, nss, gtk3
>  , coreutils, gtk-doc, docbook_xsl, docbook_xml_dtd_43 }:
>  
>  stdenv.mkDerivation rec {
>    name = "libfprint-${version}";

```suggestion
   name = "libfprint-${version}" + stdenv.lib.optionalString thinkpad "-thinkpad";
```
