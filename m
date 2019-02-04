From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fortune: 1.99.1 -> 2.6.2
Date: Mon, 04 Feb 2019 09:35:31 +0000
Message-ID: <55171.rc253395471@nixpkgs.nixlore.dev>
In-Reply-To: <55171.patch.63878ce00554@nixpkgs.nixlore.dev>
References: <55171@nixpkgs.nixlore.dev> <55171.patch.63878ce00554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55171#discussion_r253395471
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fortune/default.nix b/pkgs/tools/misc/fortune/default.nix
> @@ -1,26 +1,39 @@
> -{ stdenv, fetchurl, recode }:
> +{ stdenv, fetchurl, cmake, recode, perl }:
>  
> +let srcs = {
> +      fortune = fetchurl {
> +        url = https://github.com/shlomif/fortune-mod/archive/fortune-mod-2.6.2.tar.gz;

Make version a variable (in the let block)
```suggestion
        url = https://github.com/shlomif/fortune-mod/archive/fortune-mod-${version}.tar.gz;
```
