From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell infra: Fix cross compilation to work with new system
Date: Sat, 24 Jun 2017 00:45:27 +0000
Message-ID: <26799.rc123865973@nixpkgs.nixlore.dev>
In-Reply-To: <26799.r46114733@nixpkgs.nixlore.dev>
References: <26799@nixpkgs.nixlore.dev> <26799.r46114733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26799#discussion_r123865973
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.2.1.nix b/pkgs/development/compilers/ghc/8.2.1.nix
> @@ -1,29 +1,58 @@
> [...]
> +
> +, # TODO: Make false by default
> +  useVendoredLibffi ? true
> +
> +, # Whether to build dynamic libs for the standard library (on the target
> +  # platform). Static libs are always built.
> +  dynamic ? let triple = targetPlatform.config;
> +    # On iOS, dynamic linking is not supported

Not supported by ghc or by the target? Because iOS does allow dynamic linking these days.
