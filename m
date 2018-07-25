From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] POWER9 architecture support : Add initial support to create a powerpc64le boostrap
Date: Wed, 25 Jul 2018 15:05:02 +0000
Message-ID: <44092.rc205146539@nixpkgs.nixlore.dev>
In-Reply-To: <44092.patch.9fed3f64811d@nixpkgs.nixlore.dev>
References: <44092@nixpkgs.nixlore.dev> <44092.patch.9fed3f64811d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44092#discussion_r205146539
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/7/default.nix b/pkgs/development/compilers/gcc/7/default.nix
> @@ -88,7 +88,10 @@ let version = "7.3.0";
>          # maybe only needed on musl, PATH_MAX
>          # https://github.com/richfelker/musl-cross-make/blob/0867cdf300618d1e3e87a0a939fa4427207ad9d7/litecross/Makefile#L62
>          "--disable-libmpx"
> -      ] else [
> +      ] ++ stdenv.lib.optionals ( targetPlatform.config == "powerpc64le-unknown-linux-gnu" )  [
> +	"--with-long-double-128"
> +	"--enable-softfloat"

See what I did with the ABIs in the nixpkgs lib to lessen the cominatorial explosion in GCC. Can you use the existing functionality for soft floats, and make a new one for longer floats?
