From: "jmininger" <jmininger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellFor: Refactor for consistency and cross
Date: Thu, 02 Jan 2020 23:14:57 +0000
Message-ID: <76349.rc362664884@nixpkgs.nixlore.dev>
In-Reply-To: <76349.rc361068995@nixpkgs.nixlore.dev>
References: <76349@nixpkgs.nixlore.dev> <76349.rc361068995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76349#discussion_r362664884
X-GitHub-Login: jmininger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -477,13 +516,47 @@ stdenv.mkDerivation ({
> [...]
> -
> +    envFunc = { withHoogle ? false, ... } @ args:
> +      let
> +        name = "ghc-shell-for-${drv.name}";
> +
> +        withPackages = if withHoogle then ghcWithHoogle else ghcWithPackages;
> +
> +        ghcEnvForBuild = buildHaskellPackages.ghcWithPackages (_: setupHaskellDepends);

Comment has been added
