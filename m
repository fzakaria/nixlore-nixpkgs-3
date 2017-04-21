From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: add a ghcDefault pkgset, pointing to current default
Date: Fri, 21 Apr 2017 01:30:02 +0000
Message-ID: <25070.rc112593408@nixpkgs.nixlore.dev>
In-Reply-To: <25070.patch.ed18d4d3dc2e@nixpkgs.nixlore.dev>
References: <25070@nixpkgs.nixlore.dev> <25070.patch.ed18d4d3dc2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25070#discussion_r112593408
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5235,7 +5235,7 @@ with pkgs;
>  
>    haskell = callPackage ./haskell-packages.nix { };
>  
> -  haskellPackages = haskell.packages.ghc802.override {
> +  haskellPackages = haskell.packages.ghcDefault.override {

any reason not to have just `ghc` instead?
