From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell generic builder: enable parallel builds for GHC 8.0.2
Date: Fri, 16 Dec 2016 21:10:17 +0000
Message-ID: <21214.rc92886499@nixpkgs.nixlore.dev>
In-Reply-To: <21214.patch.d0250ad884bf@nixpkgs.nixlore.dev>
References: <21214@nixpkgs.nixlore.dev> <21214.patch.d0250ad884bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21214#discussion_r92886499
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -114,6 +114,7 @@ let
>      (optionalString (isGhcjs || versionOlder "7" ghc.version) (enableFeature enableStaticLibraries "library-vanilla"))
>      (optionalString (isGhcjs || versionOlder "7.4" ghc.version) (enableFeature enableSharedExecutables "executable-dynamic"))
>      (optionalString (isGhcjs || versionOlder "7" ghc.version) (enableFeature doCheck "tests"))
> +    (optionalString (versionOlder "8.1.1" ghc.version) "--ghc-option=-j$NIX_BUILD_CORES")

Is the version 8.1.1 here a typo or am I missing something?
