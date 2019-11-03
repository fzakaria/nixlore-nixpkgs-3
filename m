From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of vc4 cross-compile
Date: Sun, 03 Nov 2019 18:40:44 +0000
Message-ID: <72657.rc341865739@nixpkgs.nixlore.dev>
In-Reply-To: <72657.rc341860818@nixpkgs.nixlore.dev>
References: <72657@nixpkgs.nixlore.dev> <72657.rc341860818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72657#discussion_r341865739
X-GitHub-Login: Ericson2314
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

Yeah let's the diff to be gcc 6 too. We can figure out compiler selection and stuff later. The source replacement isn't fun, but it's the least invasive option. We can bring this stuff up for the platform support RFCs.
