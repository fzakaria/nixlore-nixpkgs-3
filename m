From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint: added a fork for Lenovo ThinkPad
Date: Sun, 19 May 2019 04:43:31 +0000
Message-ID: <61546.rc285363486@nixpkgs.nixlore.dev>
In-Reply-To: <61546.patch.394b43f1fd8a@nixpkgs.nixlore.dev>
References: <61546@nixpkgs.nixlore.dev> <61546.patch.394b43f1fd8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61546#discussion_r285363486
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint/default.nix b/pkgs/development/libraries/libfprint/default.nix
> @@ -1,16 +1,28 @@
> [...]
> +{ thinkpad ? false, stdenv, fetchFromGitHub, fetchurl, pkgconfig, meson, ninja, libusb, pixman, glib, nss, gtk3
> +, coreutils, gtk-doc, docbook_xsl, docbook_xml_dtd_43, openssl ? null }:
> +
> +assert thinkpad -> openssl != null;
>  
>  stdenv.mkDerivation rec {
> -  name = "libfprint-${version}";
> +  name = "libfprint-${version}" + stdenv.lib.optionalString thinkpad "-thinkpad";

Please use `pname` and reuse it anywhere there's a reference to `libfprint` (not in meta though)

When attributes `pname` and `version` are present they get concatenated with `-` to make `name`.
