From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 17 Sep 2018 17:45:31 +0000
Message-ID: <46453.rc218163444@nixpkgs.nixlore.dev>
In-Reply-To: <46453.patch.51267d3982dd@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev> <46453.patch.51267d3982dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#discussion_r218163444
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -257,20 +261,46 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
> [...]
> -            (pkgs.lib.concatMap (p: p.haskellBuildInputs) packageInputs);
> +
> +        packageInputs = map getBuildInputs selected;
> +
> +        # If `packages = [ a b ]` and `a` depends on `b`, don't build `b`, such
> +        # that `a` will take the `b` dependency from the cabal.project file.
> +        # This allows changing `b` while in the shell and have `a` use the
> +        # changes directly.

`cabal new-build` is happy to ignore any installed `b` actually. The real reason for this is to avoid building `b` with Nix at all, so that entering the nix shell doesn't require rebuilding `b` every time it changes when you're just going to ignore that version of `b`.
