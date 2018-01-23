From: "DanBurton" <DanBurton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.4: compiler and package fixes
Date: Tue, 23 Jan 2018 00:21:09 +0000
Message-ID: <34023.rc163111366@nixpkgs.nixlore.dev>
In-Reply-To: <34023.patch.8d027c1113ef@nixpkgs.nixlore.dev>
References: <34023@nixpkgs.nixlore.dev> <34023.patch.8d027c1113ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34023#discussion_r163111366
X-GitHub-Login: DanBurton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.4.1.nix b/pkgs/development/compilers/ghc/8.4.1.nix
> @@ -0,0 +1,129 @@
> [...]
> +
> +, libiconv ? null, ncurses
> +
> +, # If enabled, GHC will be built with the GPL-free but slower integer-simple
> +  # library instead of the faster but GPLed integer-gmp library.
> +  enableIntegerSimple ? false, gmp ? null
> +
> +, version ? "8.4.20180115"

Nitpick, not sure how important this is, but shouldn't this be `8.4.0.20180115`? (with the `.0` between `8.4` and the date).
