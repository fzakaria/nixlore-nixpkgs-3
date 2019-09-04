From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs: fix build and disable profiling by default
Date: Wed, 04 Sep 2019 20:06:23 +0000
Message-ID: <68009.rc320950256@nixpkgs.nixlore.dev>
In-Reply-To: <68009.patch.4fd3f72f9455@nixpkgs.nixlore.dev>
References: <68009@nixpkgs.nixlore.dev> <68009.patch.4fd3f72f9455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68009#discussion_r320950256
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -25,7 +25,7 @@ in
>  , doBenchmark ? false
>  , doHoogle ? true
>  , editedCabalFile ? null
> -, enableLibraryProfiling ? true
> +, enableLibraryProfiling ? !(ghc.isGhcjs or false)

Could this just be `!ghc.isGhcjs`?
