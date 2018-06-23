From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrentRasterbar: fix build, restructure
Date: Sat, 23 Jun 2018 05:32:54 +0000
Message-ID: <42409.rc197603345@nixpkgs.nixlore.dev>
In-Reply-To: <42409.patch.10c4d7d05ee9@nixpkgs.nixlore.dev>
References: <42409@nixpkgs.nixlore.dev> <42409.patch.10c4d7d05ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42409#discussion_r197603345
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtorrent-rasterbar/default.nix b/pkgs/development/libraries/libtorrent-rasterbar/default.nix
> @@ -1,26 +1,32 @@
> -{ stdenv, fetchurl, fetchpatch, automake, autoconf, boost, openssl, lib, libtool, pkgconfig, zlib, python, libiconv, geoip, ... }:
> +{ stdenv, lib, fetchFromGitHub, fetchpatch, pkgconfig, automake, autoconf, zlib
> +, boost, openssl, libtool, python, libiconv, geoip }:
>  
>  stdenv.mkDerivation rec {
>    name = "libtorrent-rasterbar-${version}";
>    version = "1.1.7";
> +  formattedVersion = lib.replaceChars ["."] ["_"] version;

I am (almost always) a fan of having less (garbage/temporary) attributes inside the actual `mkDerivation` attrset. While we are already touching the expression in some parts. How about you change it to something like:

```nix
{…}:
let # the `let` expression is always recursive per default
  version = "1.1.7";
  formattedVersion = lib.replaceChars ["."] ["_"] version;
in
stdenv.mkDerivation { # note the missing `rec` here
  name = "libtorrent-rasterbar-${version}";
  src = fetchFromGitHub { … };
  …
}
```
