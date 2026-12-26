From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc912: fix cross build picking up target libffi
Date: Sat, 26 Dec 2026 21:38:09 +0000
Message-ID: <607766.rc5062928052@nixpkgs.nixlore.dev>
In-Reply-To: <607766.patch.331a34368b71@nixpkgs.nixlore.dev>
References: <607766@nixpkgs.nixlore.dev> <607766.patch.331a34368b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607766#discussion_r5062928052
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226213809.xLOY5tp3zRPBTs-0uuhJYAy9wISi7K3fC5MebbrxGNQ@z>

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -328,6 +328,24 @@
>          ./ghc-define-undefined-elf-st-visibility.patch
>        ]
>  
> +      # Fixes cross-compilation, 9.12 won't get this fix

Looking through the upstream MRs, it does not look like "9.12 won't get this fix" to me. It seems to have been merged for 9.10 already, the MR for 9.12 is still open.

Does the same patch potentially apply to 9.10.3 and 9.14.2 as well, while new versions have not been released, yet?
