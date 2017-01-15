From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.0.2: use -split-sections
Date: Sun, 15 Jan 2017 10:48:50 +0000
Message-ID: <21589.rc96134877@nixpkgs.nixlore.dev>
In-Reply-To: <21589.rc94406214@nixpkgs.nixlore.dev>
References: <21589@nixpkgs.nixlore.dev> <21589.rc94406214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21589#discussion_r96134877
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -20,7 +20,10 @@
>  # TODO enable shared libs for cross-compiling
>  , enableSharedExecutables ? !isCross && (((ghc.isGhcjs or false) || stdenv.lib.versionOlder "7.7" ghc.version))
>  , enableSharedLibraries ? !isCross && (((ghc.isGhcjs or false) || stdenv.lib.versionOlder "7.7" ghc.version))
> -, enableSplitObjs ? !stdenv.isDarwin # http://hackage.haskell.org/trac/ghc/ticket/4013
> +# For GHC 8.0.2 we use split-sections instead
> +# Unsupported for Darwin/Clang, see http://hackage.haskell.org/trac/ghc/ticket/4013
> +, enableSplitObjs ? (!stdenv.isDarwin && (stdenv.lib.versionAtLeast "8.0.1" ghc.version))
> +, enableSplitSections ? (!stdenv.isDarwin && (stdenv.lib.versionOlder "8.0.1" ghc.version))

@peti sounds good. I think we should rename the option though, since objsplit would then imply section split for GHC 8.0.2 and we're overloading the term. Can we error out if `enableSplitObjs` is set and use general term such as `enableDeadCodeElimination`?
