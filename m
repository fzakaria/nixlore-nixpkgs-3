From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: wire up new binary ghc for bootstrapping
Date: Thu, 28 Dec 2017 15:11:48 +0000
Message-ID: <33129.rc158956318@nixpkgs.nixlore.dev>
In-Reply-To: <33129.rc158949490@nixpkgs.nixlore.dev>
References: <33129@nixpkgs.nixlore.dev> <33129.rc158949490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33129#discussion_r158956318
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -63,41 +66,41 @@ in rec {
> [...]
> +      bootPkgs = packages.ghc821Binary;
>        inherit (bootPkgs) alex happy;
>        inherit buildPlatform targetPlatform;
>        selfPkgs = packages.ghcHEAD;
>      };
>      ghcjs = packages.ghc7103.callPackage ../development/compilers/ghcjs {
> -      bootPkgs = packages.ghc7103;
> +      bootPkgs = packages.ghc821Binary;

I haven't bothered since it's broken before this PR.
