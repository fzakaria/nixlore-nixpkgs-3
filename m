From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-packages: Add minimal benchDepends support
Date: Tue, 28 Feb 2017 06:56:24 +0000
Message-ID: <23236.rc103387490@nixpkgs.nixlore.dev>
In-Reply-To: <23236.patch.4ab570a6d0be@nixpkgs.nixlore.dev>
References: <23236@nixpkgs.nixlore.dev> <23236.patch.4ab570a6d0be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23236#discussion_r103387490
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -37,9 +37,9 @@
>  # TODO Do we care about haddock when cross-compiling?
>  , doHaddock ? !isCross && (!stdenv.isDarwin || stdenv.lib.versionAtLeast ghc.version "7.8")
>  , passthru ? {}
> -, pkgconfigDepends ? [], libraryPkgconfigDepends ? [], executablePkgconfigDepends ? [], testPkgconfigDepends ? []
> +, pkgconfigDepends ? [], libraryPkgconfigDepends ? [], executablePkgconfigDepends ? [], testPkgconfigDepends ? [], benchPkgconfigDepends ? []
>  , testDepends ? [], testHaskellDepends ? [], testSystemDepends ? []
> -, benchDepends ? []
> +, benchDepends ? [], benchHaskellDepends ? [], benchSystemDepends ? []

I would prefer the name "benchmark" to be spelled out in those attributes to be consistent with the others. Note that we don't abbreviate "executable" or "library" either.
