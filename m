From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.4: compiler and package fixes
Date: Fri, 19 Jan 2018 12:46:40 +0000
Message-ID: <34023.rc162612749@nixpkgs.nixlore.dev>
In-Reply-To: <34023.rc162587381@nixpkgs.nixlore.dev>
References: <34023@nixpkgs.nixlore.dev> <34023.rc162587381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34023#discussion_r162612749
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix
> @@ -0,0 +1,761 @@
> [...]
> +    doCheck         = false;
> +    jailbreak       = true;
> +  });
> +
> +
> +# Non-code change
> +
> +  adjunctions = overrideCabal super.adjunctions (drv: {

@peti, the figuring out was manual work, of course -- but the maintenance (hash updates, state changes) is supported by those scripts.

There is an angle to this, however -- the dataset is structured in such a way, that paring the set of overrides down automatically is not infeasible.
