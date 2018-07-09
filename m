From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell infra: Use splicing like normal `callPackage`
Date: Mon, 09 Jul 2018 20:42:28 +0000
Message-ID: <43264.rc201140385@nixpkgs.nixlore.dev>
In-Reply-To: <43264.rc201116726@nixpkgs.nixlore.dev>
References: <43264@nixpkgs.nixlore.dev> <43264.rc201116726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43264#discussion_r201140385
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -97,7 +97,19 @@ let
> [...]
> +      ps = pkgs.__splicedPackages;
> +      scopeSpliced = pkgs.splicePackages {
> +        pkgsBuildBuild = scope.buildHaskellPackages.buildHaskellPackages;
> +        pkgsBuildHost = scope.buildHaskellPackages;
> +        pkgsHostHost = {};
> +        pkgsHostTarget = scope;
> +        pkgsTargetTarget = {};
> +      } // {

Maybe it's just all the Haskell, but I find function application before operators one of the few precedence rules I *do* remember :grin:.
