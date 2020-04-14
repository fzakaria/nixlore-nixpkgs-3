From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] C++ compilers: Be sane with standard libraries
Date: Tue, 14 Apr 2020 21:52:05 +0000
Message-ID: <85189.rc408458068@nixpkgs.nixlore.dev>
In-Reply-To: <85189.rc408417741@nixpkgs.nixlore.dev>
References: <85189@nixpkgs.nixlore.dev> <85189.rc408417741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85189#discussion_r408458068
X-GitHub-Login: matthewbauer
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

Is `+=` much faster? If so, we probably should rewrite everything to use it.
