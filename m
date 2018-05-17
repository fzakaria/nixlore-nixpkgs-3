From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] ghc, haskell-infra: Improve cross-compilation
Date: Thu, 17 May 2018 07:48:09 +0000
Message-ID: <40642.rc188866020@nixpkgs.nixlore.dev>
In-Reply-To: <40642.patch.82a847a04b5e@nixpkgs.nixlore.dev>
References: <40642@nixpkgs.nixlore.dev> <40642.patch.82a847a04b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40642#discussion_r188866020
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -19,9 +19,11 @@ in
>  , buildTarget ? ""
>  , buildTools ? [], libraryToolDepends ? [], executableToolDepends ? [], testToolDepends ? [], benchmarkToolDepends ? []
>  , configureFlags ? []
> +, buildFlags ? []
>  , description ? ""
>  , doCheck ? !isCross && (stdenv.lib.versionOlder "7.4" ghc.version)
>  , doBenchmark ? false
> +, doVerbose ? false

In the presence of `buildFlags` this attribute seems redundant?
