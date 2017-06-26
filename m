From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 17:16:53 +0000
Message-ID: <26805.rc124067449@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc124066923@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc124066923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r124067449
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -111,37 +111,37 @@ fi
> [...]
> +        NIX_@infixSalt@_CFLAGS_COMPILE="$NIX_@infixSalt@_CFLAGS_COMPILE ${NIX_@infixSalt@_CXXSTDLIB_COMPILE-@default_cxx_stdlib_compile@}"
>      fi
> -    NIX_CFLAGS_LINK="$NIX_CFLAGS_LINK $NIX_CXXSTDLIB_LINK"
> +    NIX_@infixSalt@_CFLAGS_LINK="$NIX_@infixSalt@_CFLAGS_LINK $NIX_@infixSalt@_CXXSTDLIB_LINK"
>  fi
>  
>  LD=@ldPath@/ld
>  source @out@/nix-support/add-hardening.sh

@0xABAB good to know, but this `infixSalt` is something the derivation itself controls, so it's guaranteed to not break the identifier. Shouldn't that make it OK then?
