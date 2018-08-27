From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] futhark: init at 0.6.2
Date: Mon, 27 Aug 2018 05:53:07 +0000
Message-ID: <43865.rc212871609@nixpkgs.nixlore.dev>
In-Reply-To: <43865.rc212841215@nixpkgs.nixlore.dev>
References: <43865@nixpkgs.nixlore.dev> <43865.rc212841215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43865#discussion_r212871609
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8423,7 +8425,7 @@ with pkgs;
>  
>    msitools = callPackage ../development/tools/misc/msitools { };
>  
> -  multi-ghc-travis = haskell.lib.justStaticExecutables haskellPackages.multi-ghc-travis;
> +  haskell-ci = haskell.lib.justStaticExecutables haskellPackages.haskell-ci;

While moving the non-hackage packages to a dedicated file I discovered that `multi-ghc-travis` has been renamed to `haskell-ci` and that `haskell-ci` is now on Hackage. This is explained in: https://github.com/NixOS/nixpkgs/commit/6106664ffab6dd5f6f2c1191969545d6b4f88ee1
