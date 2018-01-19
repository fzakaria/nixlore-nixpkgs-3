From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.4: compiler and package fixes
Date: Fri, 19 Jan 2018 11:10:32 +0000
Message-ID: <34023.rc162595787@nixpkgs.nixlore.dev>
In-Reply-To: <34023.rc162587381@nixpkgs.nixlore.dev>
References: <34023@nixpkgs.nixlore.dev> <34023.rc162587381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34023#discussion_r162595787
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

I use an Elaborate Set of Bash Scripts to generate the list of overrides, and this has consequences, that adding a line entry is easier than adding a wrapping set of parentheses..
