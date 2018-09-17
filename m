From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 17 Sep 2018 21:31:41 +0000
Message-ID: <46453.rc218235153@nixpkgs.nixlore.dev>
In-Reply-To: <46453.rc218225034@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev> <46453.rc218225034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#discussion_r218235153
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -214,276 +210,271 @@ let
> [...]
> +        getBuildInputs = {
> +          inherit propagatedBuildInputs otherBuildInputs allPkgconfigDepends;
> +          haskellBuildInputs = isHaskellPartition.right;
> +          systemBuildInputs = isHaskellPartition.wrong;
> +        };
> +
> +        env = buildHaskellPackages.shellFor {
> +          packages = p: [ drv ];

Ah you're right, will have to do something about this then
