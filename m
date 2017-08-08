From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GHC Head updates
Date: Tue, 08 Aug 2017 18:19:26 +0000
Message-ID: <28044.rc131992210@nixpkgs.nixlore.dev>
In-Reply-To: <28044.rc131983066@nixpkgs.nixlore.dev>
References: <28044@nixpkgs.nixlore.dev> <28044.rc131983066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28044#discussion_r131992210
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
> @@ -5,15 +5,15 @@
>    # If enabled GHC will be build with the GPL-free but slower integer-simple
>    # library instead of the faster but GPLed integer-gmp library.
>  , enableIntegerSimple ? false, gmp
> +, version ? "8.3.20170808"

I could override `src` with `overrideDerivation` but if I remember right, I couldn't do the same for `version`.
