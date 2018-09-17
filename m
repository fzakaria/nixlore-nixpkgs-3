From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 17 Sep 2018 21:35:35 +0000
Message-ID: <46453.rc218236137@nixpkgs.nixlore.dev>
In-Reply-To: <46453.rc218235738@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev> <46453.rc218235738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#discussion_r218236137
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -437,23 +437,10 @@ stdenv.mkDerivation ({
> [...]
> -        # TODO: is this still valid?
> -        export NIX_${ghcCommandCaps}_DOCDIR="${ghcEnv}/share/doc/ghc/html"
> -        ${if isHaLVM
> -            then ''export NIX_${ghcCommandCaps}_LIBDIR="${ghcEnv}/lib/HaLVM-${ghc.version}"''
> -            else ''export NIX_${ghcCommandCaps}_LIBDIR="${ghcEnv}/lib/${ghcCommand}-${ghc.version}"''}
> -        ${shellHook}
> -      '';
> +    env = buildHaskellPackages.shellFor {

Maybe it'd be better to have a `haskellLib` function for `shellFor` that takes GHC and a list of packages as arguments. Then `haskellPackages.shellFor` can be a convenience for plugging in GHC automatically and letting `packages` be a function for convenient access to the package set as an argument.
