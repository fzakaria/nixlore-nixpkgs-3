From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Small improvements to development GHC derivations
Date: Mon, 26 Dec 2016 10:10:26 +0000
Message-ID: <21393.rc93857227@nixpkgs.nixlore.dev>
In-Reply-To: <21393.patch.9f7c7405fbaf@nixpkgs.nixlore.dev>
References: <21393@nixpkgs.nixlore.dev> <21393.patch.9f7c7405fbaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21393#discussion_r93857227
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -56,11 +56,6 @@ rec {
>        inherit crossSystem;
>        selfPkgs = packages.ghcHEAD;
>      };
> -    ghcNokinds = callPackage ../development/compilers/ghc/nokinds.nix rec {

There is another reference here in the same file, the `ghcNokinds` package set, which in turn references another obsolete file: `pkgs/development/haskell-modules/configuration-ghc-nokinds.nix`.
