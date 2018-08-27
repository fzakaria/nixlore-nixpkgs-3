From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: add supports, xkdb, and many fixes
Date: Mon, 27 Aug 2018 10:43:43 +0000
Message-ID: <45657.rc212935239@nixpkgs.nixlore.dev>
In-Reply-To: <45657.rc212835434@nixpkgs.nixlore.dev>
References: <45657@nixpkgs.nixlore.dev> <45657.rc212835434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45657#discussion_r212935239
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/navit/default.nix b/pkgs/applications/misc/navit/default.nix
> @@ -21,34 +31,54 @@ stdenv.mkDerivation rec {
> [...]
>  
>    # we dont want blank screen by defaut
>    postInstall = ''
> +    # copy a better configuration for nixos desktop
> +    cp "${./navit.xml}" $out/share/navit/
>      # emulate DSAMPLE_MAP
> -    mkdir -p $out/share/navit/maps/maps
> +    mkdir -p $out/share/navit/maps/

I don't think "the way it is commonly done" and "common sense" are necessarily the same thing.

Do do that consistently we would need a style guide and automated tooling. Thats a way bigger problem to tackle.
