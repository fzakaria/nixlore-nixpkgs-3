From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell infra: Fix cross compilation to work with new system
Date: Sat, 24 Jun 2017 00:44:55 +0000
Message-ID: <26799.rc123865955@nixpkgs.nixlore.dev>
In-Reply-To: <26799.r46114733@nixpkgs.nixlore.dev>
References: <26799@nixpkgs.nixlore.dev> <26799.r46114733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26799#discussion_r123865955
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.2.1.nix b/pkgs/development/compilers/ghc/8.2.1.nix
> @@ -1,29 +1,58 @@
> [...]
>    # library instead of the faster but GPLed integer-gmp library.
> -, enableIntegerSimple ? false, gmp
> +  enableIntegerSimple ? targetPlatform != hostPlatform
> +
> +, # If enabled, use -fPIC when compiling static libs.
> +  enableRelocatedStaticLibs ? targetPlatform != hostPlatform
> +
> +, # TODO: Make false by default

Why is this a todo instead of just... doing it? :grin:
