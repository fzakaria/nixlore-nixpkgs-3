From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Sat, 26 Nov 2016 16:03:35 +0000
Message-ID: <15043.rc89673601@nixpkgs.nixlore.dev>
In-Reply-To: <15043.patch.5c6234a7d3f0@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev> <15043.patch.5c6234a7d3f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#discussion_r89673601
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -58,8 +69,14 @@ in let
> [...]
> +    inherit lib nixpkgsFun config;
>    } // args);
>  
> +  inherit (import ../stdenv {
> +    inherit lib allPackages system platform crossSystem config;
> +  }) stdenv;
> +
> +  pkgs = allPackages { inherit system stdenv config crossSystem platform; };

Note:
This commit changes the dependencies of `stdenv`, and clean-up the stdenv story by removing the `defaultStdenv` attribute as well as the `bootStdenv` argument.

Before, stdenv was provided by all-packages, which was iterating multiple time over the `top-level/default.nix` expression.  This commit changes this relation such that the `stdenv` used for building all the *final* packages depends on the `allPackages` function, which does a fix-point over the set of packages needed for the bootstrap.  And the *final* set of packages depends on the `allPackages` function and on the `stdenv` result.
