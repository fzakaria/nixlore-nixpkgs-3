From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 17 Sep 2018 18:35:36 +0000
Message-ID: <46453.rc218180319@nixpkgs.nixlore.dev>
In-Reply-To: <46453.rc218163765@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev> <46453.rc218163765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#discussion_r218180319
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -257,20 +261,46 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
> [...]
> +        ghcCommand = "${ghc.targetPrefix}${ghcCommand'}";
> +        ghcCommandCaps= pkgs.lib.toUpper ghcCommand';
> +
>          mkDrvArgs = builtins.removeAttrs args ["packages" "withHoogle"];
>        in pkgs.stdenv.mkDerivation (mkDrvArgs // {
> -        name = "ghc-shell-for-packages";
> -        nativeBuildInputs = [(withPackages (_: haskellInputs))] ++ mkDrvArgs.nativeBuildInputs or [];
> +        name = "interactive-${pkgs.lib.concatMapStringsSep "-" (p: p.name) selected}-environment";

Yeah, I think maybe just `"interactive-${name}-environment"` if it's a single package and `"interactive-multi-package-environment"` or so if it's more than one would be better.
