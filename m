From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of vc4 cross-compile
Date: Sun, 03 Nov 2019 16:39:56 +0000
Message-ID: <72657.rc341860895@nixpkgs.nixlore.dev>
In-Reply-To: <72657.rc341860818@nixpkgs.nixlore.dev>
References: <72657@nixpkgs.nixlore.dev> <72657.rc341860818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72657#discussion_r341860895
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

This also looks like it's actually GCC6, not GCC8. This would be a good opportunity figure out if we can make it possible to select Compilers when cross compiling. Right now we just do this:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/cross/default.nix#L54-L62

Adding some option for what GCC version you need would be useful.

/cc @Ericson2314
