From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 17 Sep 2018 18:34:30 +0000
Message-ID: <46453.rc218179974@nixpkgs.nixlore.dev>
In-Reply-To: <46453.rc218163444@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev> <46453.rc218163444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#discussion_r218179974
X-GitHub-Login: infinisil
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

Ahh good point, will adjust that message
