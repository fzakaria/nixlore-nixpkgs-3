From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal-install: wrap to put binutils and ghc into scope
Date: Tue, 28 Apr 2020 05:53:34 +0000
Message-ID: <85136.rc416345876@nixpkgs.nixlore.dev>
In-Reply-To: <85136.patch.659455489212@nixpkgs.nixlore.dev>
References: <85136@nixpkgs.nixlore.dev> <85136.patch.659455489212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85136#discussion_r416345876
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8490,7 +8490,14 @@ in
> [...]
>    inherit (haskellPackages) ghc;
>  
> -  cabal-install = haskell.lib.justStaticExecutables haskellPackages.cabal-install;
> +  cabal-install = with haskell.lib; overrideCabal (justStaticExecutables haskellPackages.cabal-install) (drv: {
> +    executableToolDepends = [ makeWrapper ];
> +    postInstall = ''
> +      wrapProgram $out/bin/cabal \
> +        --prefix PATH : ${lib.makeBinPath [ binutils-unwrapped haskellPackages.ghc ]}

I don't want cabal-install referencing that compiler since I use a different one most of the time. On some machines I even use a compiler that wasn't installed by Nix at all.
