From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get rid of gcc-cross-wrapper
Date: Tue, 23 May 2017 02:22:30 +0000
Message-ID: <26007.rc117885095@nixpkgs.nixlore.dev>
In-Reply-To: <26007.patch.12795a706852@nixpkgs.nixlore.dev>
References: <26007@nixpkgs.nixlore.dev> <26007.patch.12795a706852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26007#discussion_r117885095
X-GitHub-Login: matthewbauer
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

Ok so I'm not sure if I like this whole prefix thing. We generally just assume that /bin/cc and /bin/c++ are the *compilers I want to use*. Why not just leave it as is, and specify the compiler at the derivation level? The prefix thing just seems redundant when applied to Nix. I know that historically "gcc/cc" has referred to the "native" compiler, but in the Nix context, it's the **stdenv* * compiler right? Maybe I am just misunderstanding the purpose of prefixes but I'm just thinking of how annoying it would be to have to specify the right compiler I want to use for each mkDerivation call. For MacOS support, we do a "substituteInPlace --replace gcc cc" to get the clang compiler to be supported. The assumption is we will always have a compiler named "cc" that is available no matter what.
