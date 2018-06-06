From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.cc: use libc++ as default c++ standard library on darwin
Date: Wed, 06 Jun 2018 15:29:07 +0000
Message-ID: <41589.rc193454345@nixpkgs.nixlore.dev>
In-Reply-To: <41589.patch.9264e8b49b69@nixpkgs.nixlore.dev>
References: <41589@nixpkgs.nixlore.dev> <41589.patch.9264e8b49b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41589#discussion_r193454345
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -126,9 +126,9 @@ fi
>  
>  if [[ "$isCpp" = 1 ]]; then
>      if [[ "$cppInclude" = 1 ]]; then
> -        NIX_@infixSalt@_CFLAGS_COMPILE+=" ${NIX_@infixSalt@_CXXSTDLIB_COMPILE-@default_cxx_stdlib_compile@}"
> +        NIX_@infixSalt@_CFLAGS_COMPILE+=" ${NIX_@infixSalt@_CXXSTDLIB_COMPILE:-@default_cxx_stdlib_compile@}"

The missing `:` might have been a bug: since the variable is declared in `add-flags.sh` the default substitution will not come into play with `-`, only with `:-`.
