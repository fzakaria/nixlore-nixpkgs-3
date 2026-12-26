From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc912: fix cross build picking up target libffi
Date: Sat, 26 Dec 2026 22:08:04 +0000
Message-ID: <607766.rc5063039922@nixpkgs.nixlore.dev>
In-Reply-To: <607766.rc5062931811@nixpkgs.nixlore.dev>
References: <607766@nixpkgs.nixlore.dev> <607766.rc5062931811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607766#discussion_r5063039922
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -328,6 +328,24 @@
> [...]
>        ]
>  
> +      # Fixes cross-compilation, 9.12 won't get this fix
> +      # https://gitlab.haskell.org/ghc/ghc/-/issues/28053 krank:ignore-line
> +      ++
> +        lib.optionals
> +          (
> +            stdenv.hostPlatform != stdenv.targetPlatform

> How much of a difference does master vs staging make for cross-compilation? You're going to (almost) rebuild the world anyway, right?

I host [cross-compiled riscv64 cache](https://hydra.ztier.in/jobset/nixpkgs/nixos-unstable-small-cross), it's nice to have the same branch for all machines. Staging is usually where cross-compilation gets broken haha

We can get this merged to master, and when it hits staging I can make a PR to drop the `!lib.systems.equals stdenv.hostPlatform stdenv.targetPlatform` line
