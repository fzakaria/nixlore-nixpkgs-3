From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc912: fix cross build picking up target libffi
Date: Sat, 26 Dec 2026 21:39:07 +0000
Message-ID: <607766.rc5062931811@nixpkgs.nixlore.dev>
In-Reply-To: <607766.patch.331a34368b71@nixpkgs.nixlore.dev>
References: <607766@nixpkgs.nixlore.dev> <607766.patch.331a34368b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607766#discussion_r5062931811
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226213907.MPJmaOURxB3kCn0VyYVLJ0w5xDSswqvfC1sflohHQkE@z>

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

If we do this comparison at all, it should use `lib.systems.equals`.

However, I think we should just unconditionally apply the patch. There is no harm to it, right?
