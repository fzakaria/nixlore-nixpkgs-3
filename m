From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell lib: add --enable-benchmarks in doBenchmark
Date: Tue, 11 Sep 2018 09:55:23 +0000
Message-ID: <46512.rc216611628@nixpkgs.nixlore.dev>
In-Reply-To: <46512.r154130098@nixpkgs.nixlore.dev>
References: <46512@nixpkgs.nixlore.dev> <46512.r154130098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46512#discussion_r216611628
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
> @@ -106,11 +106,11 @@ rec {
>    /* doBenchmark enables dependency checking, compilation and execution
>       for benchmarks listed in the package description file.
>     */
> -  doBenchmark = drv: overrideCabal drv (drv: { doBenchmark = true; });
> +  doBenchmark = drv: appendConfigureFlag (overrideCabal drv (drv: { doBenchmark = true; })) "--enable-benchmarks";

I think we should move this logic to the [`generic-builder.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/generic-builder.nix) so that users who override `doBenchmark` manually (i.e. without using `doBenchmark`) also get the correct behavior.
