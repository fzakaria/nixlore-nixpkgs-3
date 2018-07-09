From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell infra: Use splicing like normal `callPackage`
Date: Mon, 09 Jul 2018 19:16:14 +0000
Message-ID: <43264.rc201116726@nixpkgs.nixlore.dev>
In-Reply-To: <43264.patch.f27f491784cd@nixpkgs.nixlore.dev>
References: <43264@nixpkgs.nixlore.dev> <43264.patch.f27f491784cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43264#discussion_r201116726
X-GitHub-Login: matthewbauer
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

Maybe add a parenthesis around ```pkgs.splicePackages {...}``` to make it more clear. I think that's how the precedence works but it is sometimes unclear whether this is ```(pkgs.splicePackages {...}) // {...}``` or ```pkgs.splicePackages ({...} // {...})```
