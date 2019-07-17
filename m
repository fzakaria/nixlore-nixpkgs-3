From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: Make steam optional
Date: Wed, 17 Jul 2019 22:45:54 +0000
Message-ID: <64995.rc304672851@nixpkgs.nixlore.dev>
In-Reply-To: <64995.patch.50f73e612786@nixpkgs.nixlore.dev>
References: <64995@nixpkgs.nixlore.dev> <64995.patch.50f73e612786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64995#discussion_r304672851
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
> @@ -107,7 +106,8 @@ let
>  
>      # ZDOOM
>      soundfont-fluid bzip2 game-music-emu
> -  ] ++ qt5Deps
> +  ] ++ (if isNull steam then [] else [steam])

Why not add a `withSteam ? true` and use `++ lib.optional withSteam steam`.
