From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell: Added haskellPackages.shellFor
Date: Tue, 06 Mar 2018 20:53:36 +0000
Message-ID: <36393.rc172656016@nixpkgs.nixlore.dev>
In-Reply-To: <36393.patch.9adb4d25e6a2@nixpkgs.nixlore.dev>
References: <36393@nixpkgs.nixlore.dev> <36393.patch.9adb4d25e6a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36393#discussion_r172656016
X-GitHub-Login: ElvishJerricco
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

Is this an ok way of comparing two packages for equality? I thought comparing on `pname` would be too ad-hoc and error prone.
