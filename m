From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 17:14:35 +0000
Message-ID: <26805.rc124066923@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r124066923
X-GitHub-Login: 0xABAB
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

AFAIK, @foo@ variables can also contain spaces when a nix store location contains spaces. As such this is incorrect in the general case.
