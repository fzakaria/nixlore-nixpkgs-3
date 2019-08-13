From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] icedtea_web: 1.7.1 -> 1.7.2 (plus CVE patches)
Date: Tue, 13 Aug 2019 22:57:24 +0000
Message-ID: <66444.rc313646390@nixpkgs.nixlore.dev>
In-Reply-To: <66444.patch.fc78b4120b6b@nixpkgs.nixlore.dev>
References: <66444@nixpkgs.nixlore.dev> <66444.patch.fc78b4120b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66444#discussion_r313646390
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/icedtea-web/default.nix b/pkgs/development/compilers/icedtea-web/default.nix
> @@ -1,17 +1,31 @@
> -{ stdenv, fetchurl, jdk, gtk2, xulrunner, zip, pkgconfig, perl, npapi_sdk, bash, bc }:
> +{ stdenv, fetchurl, jdk, glib, xulrunner, zip, pkgconfig, perl, npapi_sdk, bash, bc, git }:
> +let
> +
> +cveFixes = fetchurl {

Can you put something similar to what's in your summary here?
i.e what cve's are fixed?
