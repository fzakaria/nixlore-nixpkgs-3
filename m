From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Wed, 29 Aug 2018 19:10:06 +0000
Message-ID: <45727.rc213800203@nixpkgs.nixlore.dev>
In-Reply-To: <45727.patch.2cbde8479981@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev> <45727.patch.2cbde8479981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#discussion_r213800203
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/7.10.3.nix b/pkgs/development/compilers/ghc/7.10.3.nix
> @@ -16,7 +16,7 @@
>  
>  , # If enabled, GHC will be built with the GPL-free but slower integer-simple
>    # library instead of the faster but GPLed integer-gmp library.
> -  enableIntegerSimple ? !(gmp.meta.available or false), gmp
> +  enableIntegerSimple ? false, gmp ? null

IMO ```gmp ? null``` is confusing to new users. gmp will never be null even if gmp is broken.
