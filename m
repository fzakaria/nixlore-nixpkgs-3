From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add haskell-ide-engine.
Date: Thu, 21 Dec 2017 20:15:19 +0000
Message-ID: <32947.rc158368778@nixpkgs.nixlore.dev>
In-Reply-To: <32947.rc158367433@nixpkgs.nixlore.dev>
References: <32947@nixpkgs.nixlore.dev> <32947.rc158367433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32947#discussion_r158368778
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
> @@ -71,4 +71,12 @@ self: super: {
> [...]
>  
> +  # There's no 8.2 testsuite
> +  ghc-exactprint = dontCheck super.ghc-exactprint;
> +
> +  # Missing FlexibleContexts in test suite
> +  monad-memo = dontCheck super.monad-memo;
> +
> +  haddock-api = super.haddock-api.override

Right, I confused myself about the order of overrides, I didn't want to overwrite the old versions uses in 7.10 and 7.8. Will fix.
