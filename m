From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell lib: add --enable-benchmarks in doBenchmark
Date: Tue, 11 Sep 2018 15:16:55 +0000
Message-ID: <46512.rc216708772@nixpkgs.nixlore.dev>
In-Reply-To: <46512.rc216611628@nixpkgs.nixlore.dev>
References: <46512@nixpkgs.nixlore.dev> <46512.rc216611628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46512#discussion_r216708772
X-GitHub-Login: michaelpj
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

Good point! If they're broken in the same way then I'm okay with this. I'll change the PR to do it the way you suggest.
