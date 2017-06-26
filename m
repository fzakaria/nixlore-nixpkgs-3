From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 18:06:01 +0000
Message-ID: <26805.rc124078895@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc124066923@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc124066923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r124078895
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

Unless there is a reason to keep the name `infixSalt`, why not name the symbol `target_platform_with_dashed_replaced_by_underscores` (I have nothing against long identifiers, as you can see)?
