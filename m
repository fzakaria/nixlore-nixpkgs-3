From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get rid of gcc-cross-wrapper
Date: Tue, 23 May 2017 02:55:20 +0000
Message-ID: <26007.rc117888017@nixpkgs.nixlore.dev>
In-Reply-To: <26007.rc117884025@nixpkgs.nixlore.dev>
References: <26007@nixpkgs.nixlore.dev> <26007.rc117884025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26007#discussion_r117888017
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -162,87 +166,87 @@ stdenv.mkDerivation {
> [...]
> -        export real_cc=gcc
> -        export real_cxx=g++
> +      if [ -e $ccPath/${prefix}gcc ]; then
> +        wrap ${prefix}gcc ${./cc-wrapper.sh} $ccPath/${prefix}gcc
> +        ln -s ${prefix}gcc $out/bin/${prefix}cc
> +        export real_cc=${prefix}gcc
> +        export real_cxx=${prefix}g++
>        elif [ -e $ccPath/clang ]; then

LLVM is multi-target---the unwrapped clang binaries support everything and thus don't need a prefix (which would require needless extra building).

Wrapped Clang however is target-specific as libc is target-specific, and even if libc is not part of cc-wrapper, we still want separate wrappers scrips so `NIX_CFLAGS_COMPILE` and friends don't get jumbled up (I sed those environment variables in a follow up commit).

Confusing, isn't it?
