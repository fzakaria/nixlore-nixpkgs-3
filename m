From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: Remove static libs using host platform extension
Date: Wed, 28 Nov 2018 02:26:18 +0000
Message-ID: <51155.rc236921236@nixpkgs.nixlore.dev>
In-Reply-To: <51155.rc236918074@nixpkgs.nixlore.dev>
References: <51155@nixpkgs.nixlore.dev> <51155.rc236918074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51155#discussion_r236921236
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -70,7 +70,8 @@ let
>            # Remove static libraries in case dynamic are available.
>            for i in $out/lib/*.a; do
>              name="$(basename "$i")"
> -            if [ -e "$lib/lib/''${name%.a}.so" ] || [ -e "''${i%.a}.so" ]; then
> +            ext="${stdenv.hostPlatform.extensions.sharedLibrary}"
> +            if [ -e "$lib/lib/''${name%.a}$ext" ] || [ -e "''${i%.a}$ext" ]; then

I don't think that's true here. We only want to remove the `.a` files when the corresponding dynamic library exists. If there's a `.a` that doesn't correspond to a dynamic lib, we need to keep it around.
