From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get rid of gcc-cross-wrapper
Date: Tue, 23 May 2017 02:13:45 +0000
Message-ID: <26007.rc117884286@nixpkgs.nixlore.dev>
In-Reply-To: <26007.patch.12795a706852@nixpkgs.nixlore.dev>
References: <26007@nixpkgs.nixlore.dev> <26007.patch.12795a706852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26007#discussion_r117884286
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -162,87 +166,87 @@ stdenv.mkDerivation {
> [...]
>  
> -      if [ -e $ccPath/g++ ]; then
> -        wrap g++ ${./cc-wrapper.sh} $ccPath/g++
> -        ln -s g++ $out/bin/c++
> +      if [ -e $ccPath/${prefix}g++ ]; then
> +        wrap ${prefix}g++ ${./cc-wrapper.sh} $ccPath/${prefix}g++
> +        ln -s ${prefix}g++ $out/bin/${prefix}c++
>        elif [ -e $ccPath/clang++ ]; then

here too? unless something is special about clang
