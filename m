From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluespec: init at unstable-2020.02.07
Date: Fri, 07 Feb 2020 23:03:55 +0000
Message-ID: <79468.rc376648162@nixpkgs.nixlore.dev>
In-Reply-To: <79468.r355486356@nixpkgs.nixlore.dev>
References: <79468@nixpkgs.nixlore.dev> <79468.r355486356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79468#discussion_r376648162
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bluespec-bsc/default.nix b/pkgs/development/compilers/bluespec-bsc/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +, verilog
> +, xorg
> +, zlib
> +}:
> +
> +let
> +  gmp-static = gmp.override { withStatic = true; };
> +  ghcWithPackages = haskell.packages.ghc844.ghc.withPackages (g: (with g; [old-time regex-compat syb]));

We can just use the default Haskell compiler, since Bluespec should compile with any choice, at the moment.
