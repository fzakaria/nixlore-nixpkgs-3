From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] C++ compilers: Be sane with standard libraries
Date: Wed, 15 Apr 2020 03:19:17 +0000
Message-ID: <85189.rc408557315@nixpkgs.nixlore.dev>
In-Reply-To: <85189.rc408417741@nixpkgs.nixlore.dev>
References: <85189@nixpkgs.nixlore.dev> <85189.rc408417741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85189#discussion_r408557315
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -127,11 +125,16 @@ if [ "$NIX_@infixSalt@_ENFORCE_NO_NATIVE" = 1 ]; then
> [...]
> +fi
> +NIX_@infixSalt@_CFLAGS_LINK="$NIX_@infixSalt@_CSTDLIB_LINK  $NIX_@infixSalt@_CFLAGS_LINK"
> +
>  if [[ "$isCpp" = 1 ]]; then
> -    if [[ "$cppInclude" = 1 ]]; then
> -        NIX_@infixSalt@_CFLAGS_COMPILE+=" ${NIX_@infixSalt@_CXXSTDLIB_COMPILE:-@default_cxx_stdlib_compile@}"
> +    if [[ "$stdInclude" = 1 ]]; then
> +        NIX_@infixSalt@_CFLAGS_COMPILE="$NIX_@infixSalt@_CXXSTDLIB_COMPILE $NIX_@infixSalt@_CFLAGS_COMPILE"

The order does sometimes matter: wrapper-provided things should generally be overrideable by explicit arguments.

What I currently have causes a *segfault* during bootstrapping, so we are far from being able to see what `+=` we can get away with, sadly.
