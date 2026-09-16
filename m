From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/quake3-server: add default baseq3
Date: Wed, 16 Sep 2026 20:57:51 +0000
Message-ID: <551446.rc4030714075@nixpkgs.nixlore.dev>
In-Reply-To: <551446.patch.8573545bb811@nixpkgs.nixlore.dev>
References: <551446@nixpkgs.nixlore.dev> <551446.patch.8573545bb811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551446#discussion_r4030714075
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260916205751.f6FA5EStrG0zv-4UbO4JrW3-rxkKGWmTPlR-4taZNZY@z>

> diff --git a/nixos/modules/services/games/quake3-server.nix b/nixos/modules/services/games/quake3-server.nix
> @@ -21,31 +21,11 @@ let
> [...]
> -  };
> -
>    home = pkgs.runCommand "quake3-home" { } ''
>      mkdir -p $out/.q3a/baseq3
> -
> -    for file in ${cfg.baseq3}/*; do
> -      ln -s $file $out/.q3a/baseq3/$(basename $file)
> +    for file in $(find -L ${cfg.baseq3} -maxdepth 2 -name '*.pk3'); do

What's the reason for this change?
