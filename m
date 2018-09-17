From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 17 Sep 2018 21:22:41 +0000
Message-ID: <46453.rc218232452@nixpkgs.nixlore.dev>
In-Reply-To: <46453.rc218225034@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev> <46453.rc218225034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#discussion_r218232452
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

Hmm right, I guess it doesn't matter much though, because the `p` is ignored anyways, so no dependencies come from that set anyways. It was the easiest way to get access to `shellFor`.
