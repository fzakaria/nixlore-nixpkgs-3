From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 17 Sep 2018 21:33:58 +0000
Message-ID: <46453.rc218235738@nixpkgs.nixlore.dev>
In-Reply-To: <46453.patch.51267d3982dd@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev> <46453.patch.51267d3982dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#discussion_r218235738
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

@Infinisil In the case of cross compilation, this will give you a shell with a native GHC rather than a cross compiling GHC, won't it?
