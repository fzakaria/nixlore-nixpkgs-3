From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get rid of gcc-cross-wrapper
Date: Tue, 23 May 2017 02:57:34 +0000
Message-ID: <26007.rc117888233@nixpkgs.nixlore.dev>
In-Reply-To: <26007.rc117885095@nixpkgs.nixlore.dev>
References: <26007@nixpkgs.nixlore.dev> <26007.rc117885095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26007#discussion_r117888233
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -162,87 +166,87 @@ stdenv.mkDerivation {
> [...]
> +      if [ -e $ccPath/${prefix}g++ ]; then
> +        wrap ${prefix}g++ ${./cc-wrapper.sh} $ccPath/${prefix}g++
> +        ln -s ${prefix}g++ $out/bin/${prefix}c++
>        elif [ -e $ccPath/clang++ ]; then
> -        wrap clang++ ${./cc-wrapper.sh} $ccPath/clang++
> -        ln -s clang++ $out/bin/c++
> +        wrap ${prefix}clang++ ${./cc-wrapper.sh} $ccPath/clang++
> +        ln -s ${prefix}clang++ $out/bin/${prefix}c++

Some derivations need to build stuff to be run as part of the build. This seems odd but seems to be quite common, actually. For those ones, we need to have both compilers on the PATH and not have them clobber.

In some grand future where we turn all makesfiles into Nix or something, hopefully we can do away with this, but until then we're out of luck.
