From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghc: Add `enableDwarf` flag, off by default.
Date: Wed, 23 Jan 2019 23:19:15 +0000
Message-ID: <52255.rc250411927@nixpkgs.nixlore.dev>
In-Reply-To: <52255.patch.c93080b9ec3f@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev> <52255.patch.c93080b9ec3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255#discussion_r250411927
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -174,18 +209,39 @@ in {
> [...]
> +        # when anything hard-depends on it.
>          integer-gmp = null;
>        };
>      });
>  
> +    # The dwarf attribute set contains package sets for all the GHC compilers
> +    # with all packages compiled with `-g` debugging info.
> +    dwarf = pkgs.lib.genAttrs normalGhcCompilers (name: packages."${name}".override {

@nh2, I just realized that with the current construction it is not possible to apply further overrides to the `dwarf` package set. This seems like a major limitation that I will inevitably run into.
