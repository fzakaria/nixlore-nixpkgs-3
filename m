From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add haskell-ide-engine.
Date: Fri, 29 Dec 2017 14:49:23 +0000
Message-ID: <32947.rc159068869@nixpkgs.nixlore.dev>
In-Reply-To: <32947.patch.961907de4748@nixpkgs.nixlore.dev>
References: <32947@nixpkgs.nixlore.dev> <32947.patch.961907de4748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32947#discussion_r159068869
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1019,4 +1019,14 @@ self: super: {
>        { patches = (drv.patches or []) ++ [ patch ];
>          editedCabalFile = null;
>        });
> +
> +  # https://github.com/haskell/cabal/issues/4969
> +  haddock-library_1_4_4 = dontHaddock
> +    (super.haddock-library_1_4_4.override
> +       { # The 'attoparsec' haddock-library depends on is its own

This issue is fixed in 40a3d775a5887ccc944d009032f70f0dd2b891f7. `cabal2nix-1.7.1` no longer generates the bogus dependency.
