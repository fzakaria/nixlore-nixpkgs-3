From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of vc4 cross-compile
Date: Sun, 03 Nov 2019 16:38:25 +0000
Message-ID: <72657.rc341860818@nixpkgs.nixlore.dev>
In-Reply-To: <72657@nixpkgs.nixlore.dev>
References: <72657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72657#discussion_r341860818
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
> @@ -130,7 +131,12 @@ stdenv.mkDerivation ({
>  
>    builder = ../builder.sh;
>  
> -  src = fetchurl {
> +  src = if stdenv.targetPlatform.isVc4 then fetchFromGitHub {
> +    owner = "itszor";
> +    repo = "gcc-vc4";

GCC forks are hard to maintain. Not sure how to handle this though
