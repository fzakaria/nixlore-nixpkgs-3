From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreswan: 3.31 -> 3.32
Date: Sun, 31 May 2020 13:20:49 +0000
Message-ID: <88098.rc432946545@nixpkgs.nixlore.dev>
In-Reply-To: <88098.patch.d0cb57b10c25@nixpkgs.nixlore.dev>
References: <88098@nixpkgs.nixlore.dev> <88098.patch.d0cb57b10c25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88098#discussion_r432946545
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/libreswan/default.nix b/pkgs/tools/networking/libreswan/default.nix
> @@ -6,7 +6,7 @@
>  
>  let
>    optional = stdenv.lib.optional;
> -  version = "3.31";
> +  version = "3.32";
>    name = "libreswan-${version}";

Nitpick: it seems there is no reason why `optional`, `version` and `name` should be defined here.

I suggest removing these 3 lines. Then adding `pname` and `version` to `mkDerivation` below and expanding `optional` into `stdenv.lib.optional`.

This is just a matter of taste, though. That's why I am just adding as an extra comment, not part of the review.
