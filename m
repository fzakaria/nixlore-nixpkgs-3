From: "mightybyte" <mightybyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add a callHackage variant that doesn't require all-cabal-hashes
Date: Wed, 26 Dec 2018 15:02:20 +0000
Message-ID: <52848.rc244006741@nixpkgs.nixlore.dev>
In-Reply-To: <52848.rc243947461@nixpkgs.nixlore.dev>
References: <52848@nixpkgs.nixlore.dev> <52848.rc243947461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52848#discussion_r244006741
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

When I change it to the following:

```
    callHackageDirect = {pkg, ver, sha256}@args:
      let pkgver = "${pkg}-${ver}";
      in callPackageKeepDeriver (pkgs.fetchzip {
           url = "http://hackage.haskell.org/package/${pkgver}/${pkgver}.tar.gz";
           inherit sha256;
         }) {};
```

I get this error:

```
error: opening file '/nix/store/3vlj5ajyc56hishmz7qna2n8mmpr24h1-source/default.nix': No such file or directory
```
