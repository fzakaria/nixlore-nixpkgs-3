From: "justinwoo" <justinwoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] purescript: fix purescript derivation using easy-purescript-nix
Date: Wed, 20 Mar 2019 13:49:19 +0000
Message-ID: <57927.rc267346168@nixpkgs.nixlore.dev>
In-Reply-To: <57927.rc267341473@nixpkgs.nixlore.dev>
References: <57927@nixpkgs.nixlore.dev> <57927.rc267341473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57927#discussion_r267346168
X-GitHub-Login: justinwoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7137,8 +7137,8 @@ in
>  
>    all-cabal-hashes = callPackage ../data/misc/hackage { };
>  
> -  # Build with ghc 8.4 due to https://github.com/NixOS/nixpkgs/issues/53597
> -  purescript = haskell.lib.justStaticExecutables haskell.packages.ghc844.purescript;
> +  purescript = callPackage ../development/compilers/purescript/purescript { inherit pkgs; };

Is it necessary to use callPackage instead of simply importing the derivation and providing pkgs? Or is it that it's expected all derivations in nixpkgs should be used via callPackage?
