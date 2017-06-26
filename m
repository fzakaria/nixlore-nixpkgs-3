From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell infra: Fix cross compilation to work with new system
Date: Mon, 26 Jun 2017 16:09:03 +0000
Message-ID: <26799.rc124051853@nixpkgs.nixlore.dev>
In-Reply-To: <26799.rc123865938@nixpkgs.nixlore.dev>
References: <26799@nixpkgs.nixlore.dev> <26799.rc123865938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26799#discussion_r124051853
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.2.1.nix b/pkgs/development/compilers/ghc/8.2.1.nix
> @@ -1,29 +1,58 @@
> [...]
> +  # TODO: redundancy betweeen the configuration files and this in
> +  # picking the appropriate LLVM version.
> +  llvmPackages_39
> +
> +, # If enabled, GHC will be build with the GPL-free but slower integer-simple
>    # library instead of the faster but GPLed integer-gmp library.
> -, enableIntegerSimple ? false, gmp
> +  enableIntegerSimple ? targetPlatform != hostPlatform

Honestly, I probably skipped it at first issue before, and never returned. Good catch.
