From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 17 Sep 2018 21:29:41 +0000
Message-ID: <46453.rc218234470@nixpkgs.nixlore.dev>
In-Reply-To: <46453.rc218225034@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev> <46453.rc218225034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#discussion_r218234470
X-GitHub-Login: ElvishJerricco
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

@Infinisil Does it control where GHC comes from? This will get the GHC for targeting the build platform.
