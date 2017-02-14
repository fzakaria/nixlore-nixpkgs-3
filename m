From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: support Haskell Program Coverage (HPC)
Date: Tue, 14 Feb 2017 17:48:52 +0000
Message-ID: <22797.rc101097530@nixpkgs.nixlore.dev>
In-Reply-To: <22797.patch.4c651dcbff38@nixpkgs.nixlore.dev>
References: <22797@nixpkgs.nixlore.dev> <22797.patch.4c651dcbff38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22797#discussion_r101097530
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -118,7 +123,8 @@ let
>      (optionalString (isGhcjs || versionOlder "7" ghc.version) (enableFeature enableStaticLibraries "library-vanilla"))
>      (optionalString (isGhcjs || versionOlder "7.4" ghc.version) (enableFeature enableSharedExecutables "executable-dynamic"))
>      (optionalString (isGhcjs || versionOlder "7" ghc.version) (enableFeature doCheck "tests"))
> -  ] ++ optionals (enableDeadCodeElimination && (stdenv.lib.versionOlder "8.0.1" ghc.version)) [
> +  ] ++ optional doCoverage "--enable-coverage"

I would like 

    optionalString (stdenv.lib.versionOlder "7.8" ghc.version) (enableFeature doCoverage "coverage")

best. It's longer and more complicated, but I like the notion that features, which are not enabled, are explicitly disabled at configure time.
