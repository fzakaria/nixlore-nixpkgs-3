From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Wed, 27 Jun 2018 21:35:41 +0000
Message-ID: <42060.rc198648885@nixpkgs.nixlore.dev>
In-Reply-To: <42060.rc197905217@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev> <42060.rc197905217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#discussion_r198648885
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5855,14 +5838,7 @@ with pkgs;
> [...]
> -      let
> -        pkgsCross = nixpkgsFun {
> -          # Ben Nanonote system
> -          crossSystem = lib.systems.examples.ben-nanonote;
> -        };
> -      in
> -        pkgsCross.buildPackages.gccCrossStageStatic;
> +    gccCross = pkgsCross.ben-nanonote.buildPackages.gcc;

`gccCrossStageStatic`. No `libc` is needed.
