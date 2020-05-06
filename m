From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enhanced support for Gerbil, Gambit
Date: Wed, 06 May 2020 16:58:42 +0000
Message-ID: <86843.rc420945996@nixpkgs.nixlore.dev>
In-Reply-To: <86843.rc420906036@nixpkgs.nixlore.dev>
References: <86843@nixpkgs.nixlore.dev> <86843.rc420906036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86843#discussion_r420945996
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8131,10 +8131,13 @@ in
> [...]
> -  gerbil = callPackage ../development/compilers/gerbil { stdenv = gccStdenv; };
> -  gerbil-unstable = callPackage ../development/compilers/gerbil/unstable.nix { stdenv = gccStdenv; };
> +  gambit = callPackage ../development/compilers/gambit { };
> +  gambit-unstable = callPackage ../development/compilers/gambit/unstable.nix { };
> +  gerbil = callPackage ../development/compilers/gerbil { };
> +  gerbil-unstable = callPackage ../development/compilers/gerbil/unstable.nix { };
> +  gerbil-support = callPackage ../development/compilers/gerbil/gerbil-support.nix { };
> +  gerbilPackage = gerbil-support.gerbilPackage;

gerbilPackage at the top-level makes overlays slightly easier, but is just for convenience.
