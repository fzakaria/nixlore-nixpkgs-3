From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.0.2: use -split-sections
Date: Tue, 03 Jan 2017 13:57:43 +0000
Message-ID: <21589.rc94408257@nixpkgs.nixlore.dev>
In-Reply-To: <21589.rc94406214@nixpkgs.nixlore.dev>
References: <21589@nixpkgs.nixlore.dev> <21589.rc94406214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21589#discussion_r94408257
X-GitHub-Login: peti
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

Yes, that sounds like a good compromise. We can also abstract the issue somewhat by adding an appropriate `haskell.lib.dontDeadStrip` function that hides the implementation. If it turns out that we need to control those flags in dozens of packages, then I'm all for (a) adding an appropriate option to the generic builder and (b) teaching cabal2nix to generate them when necessary.
