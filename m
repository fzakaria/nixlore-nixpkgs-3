From: "mightybyte" <mightybyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add a callHackage variant that doesn't require all-cabal-hashes
Date: Sun, 27 Jan 2019 17:30:11 +0000
Message-ID: <52848.rc251246742@nixpkgs.nixlore.dev>
In-Reply-To: <52848.rc249606464@nixpkgs.nixlore.dev>
References: <52848@nixpkgs.nixlore.dev> <52848.rc249606464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52848#discussion_r251246742
X-GitHub-Login: mightybyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -176,6 +176,17 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
> [...]
> +    # versions released before whatever version of all-cabal-hashes you happen
> +    # to be currently using.
> +    callHackageDirect = {pkg, ver, sha256}@args:
> +      let pkgver = "${pkg}-${ver}";
> +      in self.callCabal2nix pkg (pkgs.fetchzip {
> +           url = "http://hackage.haskell.org/package/${pkgver}/${pkgver}.tar.gz";
> +           inherit sha256;
> +         }) {};

Good call.  I eliminated the hard coded empty set, so now the caller supplies it.
