From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gradle2nix: init
Date: Fri, 17 Jan 2020 08:47:24 +0000
Message-ID: <77422.rc367823767@nixpkgs.nixlore.dev>
In-Reply-To: <77422.patch.0e3502afa406@nixpkgs.nixlore.dev>
References: <77422@nixpkgs.nixlore.dev> <77422.patch.0e3502afa406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77422#discussion_r367823767
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shattered-pixel-dungeon/default.nix b/pkgs/games/shattered-pixel-dungeon/default.nix
> @@ -1,15 +1,6 @@
> [...]
> -, fetchFromGitHub
> -, gradle_5
> -, perl
> -, jre
> -, xorg
> -, openal
> -}:
> +{ stdenv, fetchFromGitHub, buildGradle, jre, makeWrapper, xorg, openal, makeDesktopItem }:

Could you keep the args in separate lines? It's more diff friendly
