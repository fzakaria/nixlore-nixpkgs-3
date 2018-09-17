From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 17 Sep 2018 17:49:13 +0000
Message-ID: <46453.rc218164708@nixpkgs.nixlore.dev>
In-Reply-To: <46453.patch.51267d3982dd@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev> <46453.patch.51267d3982dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#discussion_r218164708
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -257,20 +261,46 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
> [...]
> +          export NIX_${ghcCommandCaps}="${ghcEnv}/bin/${ghcCommand}"
> +          export NIX_${ghcCommandCaps}PKG="${ghcEnv}/bin/${ghcCommand}-pkg"
> +          # TODO: is this still valid?
> +          export NIX_${ghcCommandCaps}_DOCDIR="${ghcEnv}/share/doc/ghc/html"
> +          ${if ghc.isHaLVM or false
> +              then ''export NIX_${ghcCommandCaps}_LIBDIR="${ghcEnv}/lib/HaLVM-${ghc.version}"''
> +              else ''export NIX_${ghcCommandCaps}_LIBDIR="${ghcEnv}/lib/${ghcCommand}-${ghc.version}"''}
> +          ${mkDrvArgs.shellHook or ""}

I like adding these environment variables, but I'm pretty sure it needn't be done in a `shellHook`. Maybe I'm being picky, but I think it seems nicer to just set them as `mkDerivation` arguments to me :P
