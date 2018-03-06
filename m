From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell: Added haskellPackages.shellFor
Date: Tue, 06 Mar 2018 21:21:40 +0000
Message-ID: <36393.rc172663839@nixpkgs.nixlore.dev>
In-Reply-To: <36393.rc172656016@nixpkgs.nixlore.dev>
References: <36393@nixpkgs.nixlore.dev> <36393.rc172656016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36393#discussion_r172663839
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -188,6 +188,52 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
> [...]
> +    #     bash$ nix-shell --run "cabal new-build all"
> +    shellFor = { packages, withHoogle ? false, ... } @ args:
> +      let
> +        selected = packages self;
> +        packageInputs = builtins.map (p: p.override { mkDerivation = haskellLib.extractBuildInputs p.compiler; }) selected;
> +        haskellInputs =
> +          builtins.filter
> +            (input: pkgs.lib.all (p: builtins.toString input != builtins.toString p) selected)

Yeah, this is the right way. Though I'd do `input.outPath != p.outPath`
