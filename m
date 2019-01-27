From: "mightybyte" <mightybyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add a callHackage variant that doesn't require all-cabal-hashes
Date: Sun, 27 Jan 2019 17:33:19 +0000
Message-ID: <52848.rc251246856@nixpkgs.nixlore.dev>
In-Reply-To: <52848.rc243947461@nixpkgs.nixlore.dev>
References: <52848@nixpkgs.nixlore.dev> <52848.rc243947461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52848#discussion_r251246856
X-GitHub-Login: mightybyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -176,6 +176,17 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
> [...]
>  
> +    # This function does not depend on all-cabal-hashes and therefore will work
> +    # for any version that has been released on hackage as opposed to only
> +    # versions released before whatever version of all-cabal-hashes you happen
> +    # to be currently using.
> +    callHackageDirect = {pkg, ver, sha256}@args:
> +      let pkgver = "${pkg}-${ver}";
> +      in self.callCabal2nix pkg (pkgs.fetchzip {

I'm not sure why `callHackage` uses `callPackageKeepDeriver`, but I played around with it and couldn't get it to work using `callPackageKeepDeriver` even trying @shlevy's suggestion of calling it on top of `cabal2nix`.  If you look at `callCabal2nix`, you'll set that it ultimately calls `callPackageKeepDeriver`, so I think this formulation should be fine.
