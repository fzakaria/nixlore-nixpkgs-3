From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Purge stdenv.cross
Date: Wed, 28 Jun 2017 04:55:36 +0000
Message-ID: <26884.rc124452008@nixpkgs.nixlore.dev>
In-Reply-To: <26884.rc124224079@nixpkgs.nixlore.dev>
References: <26884@nixpkgs.nixlore.dev> <26884.rc124224079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26884#discussion_r124452008
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
> @@ -1,7 +1,9 @@
>  { stdenv, lib, fetchurl, fetchpatch
>  , zlib, xz, python2, findXMLCatalogs, libiconv
> -, pythonSupport ? (! stdenv ? cross)
> +, buildPlatform, hostPlatform
> +, pythonSupport ? buildPlatform == hostPlatform
>  , icuSupport ? false, icu ? null }:
> +}:

Thanks; fixed
