From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: re-enable aarch64, disable parallel builds on that arch.
Date: Tue, 07 Aug 2018 18:10:33 +0000
Message-ID: <44482.rc208331972@nixpkgs.nixlore.dev>
In-Reply-To: <44482.rc208330407@nixpkgs.nixlore.dev>
References: <44482@nixpkgs.nixlore.dev> <44482.rc208330407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44482#discussion_r208331972
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -117,7 +117,9 @@ let
>    # We cannot enable -j<n> parallelism for libraries because GHC is far more
>    # likely to generate a non-determistic library ID in that case. Further
>    # details are at <https://github.com/peti/ghc-library-id-bug>.
> -  enableParallelBuilding = (versionOlder "7.8" ghc.version && !hasActiveLibrary) || versionOlder "8.0.1" ghc.version;
> +  #
> +  # Currently disabled for aarch64. See https://ghc.haskell.org/trac/ghc/ticket/15449.
> +  enableParallelBuilding = ((versionOlder "7.8" ghc.version && !hasActiveLibrary) || versionOlder "8.0.1" ghc.version) && !(buildPlatform.isAarch64);

Ditto here, please review @Ericson2314
