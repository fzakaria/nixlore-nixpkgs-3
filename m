From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binutils: use shared libs
Date: Tue, 04 Sep 2018 20:14:52 +0000
Message-ID: <46056.rc215051872@nixpkgs.nixlore.dev>
In-Reply-To: <46056.patch.beb063a1031c@nixpkgs.nixlore.dev>
References: <46056@nixpkgs.nixlore.dev> <46056.patch.beb063a1031c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46056#discussion_r215051872
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -1,18 +1,23 @@
> -{ stdenv, buildPackages
> +{ stdenv, lib, buildPackages
>  , fetchurl, zlib, autoreconfHook264
> +# Enabling all targets increases output size to a multiple.
> +, withAllTargets ? false, libbfd, libopcodes
> +, enableShared ? true

I'm not sure we even need this, but I suppose it doesn't hurt.
