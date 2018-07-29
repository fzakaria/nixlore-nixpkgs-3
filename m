From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pakcs: 1.14.0 -> 2.0.2
Date: Sun, 29 Jul 2018 20:44:24 +0000
Message-ID: <43971.rc205986486@nixpkgs.nixlore.dev>
In-Reply-To: <43971.patch.0186ec73291f@nixpkgs.nixlore.dev>
References: <43971@nixpkgs.nixlore.dev> <43971.patch.0186ec73291f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43971#discussion_r205986486
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/pakcs/default.nix b/pkgs/development/compilers/pakcs/default.nix
> @@ -1,139 +1,72 @@
> [...]
> -    # Prevent embedding the derivation build directory as temp.
> -    export TEMP=/tmp
> -
> -    # Copy to in place build location and run the build.
> +    mkdir -p $out/pakcs
>      cp -r * $out/pakcs
> -    (cd $out/pakcs ; make)
> +    (cd $out/pakcs ; make -j$NIX_BUILD_CORES $makeFlags)

What's this needed for exactly? Does a normal `make` not work?
