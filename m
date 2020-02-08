From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluespec: init at unstable-2020.02.07
Date: Sat, 08 Feb 2020 19:59:45 +0000
Message-ID: <79468.rc376730546@nixpkgs.nixlore.dev>
In-Reply-To: <79468.rc376648013@nixpkgs.nixlore.dev>
References: <79468@nixpkgs.nixlore.dev> <79468.rc376648013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79468#discussion_r376730546
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bluespec-bsc/default.nix b/pkgs/development/compilers/bluespec-bsc/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +, pkgconfig
> +, verilog
> +, xorg
> +, zlib
> +}:
> +
> +let
> +  gmp-static = gmp.override { withStatic = true; };

I feel like we should fix that too, though. Like why does *yices* need a static GMP? That seems very suspicious; I guess they could keep it as a completely internal to their `.so` (and none of the symbols get exposed by the linker)... Strange.
