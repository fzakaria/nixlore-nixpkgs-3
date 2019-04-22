From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperrogue: add .desktop file and icon
Date: Mon, 22 Apr 2019 10:18:24 +0000
Message-ID: <59946.rc277257185@nixpkgs.nixlore.dev>
In-Reply-To: <59946.patch.328b1d3cd52d@nixpkgs.nixlore.dev>
References: <59946@nixpkgs.nixlore.dev> <59946.patch.328b1d3cd52d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59946#discussion_r277257185
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hyperrogue/default.nix b/pkgs/games/hyperrogue/default.nix
> @@ -16,6 +16,39 @@ stdenv.mkDerivation rec {
> [...]
> +    comment = meta.description;
> +    icon = "hyperrogue";
> +    exec = "hyperrogue";
> +    categories = "Game;AdventureGame;";
> +  };
> +
> +  postInstall = ''
> +    mkdir -p $out/share/applications

Nit: these `mkdir + cp` combos could be replaced by single calls to `install`.
