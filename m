From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] frogatto: init at 0.0.2018-12-09
Date: Sat, 29 Dec 2018 15:31:30 +0000
Message-ID: <52989.rc244497256@nixpkgs.nixlore.dev>
In-Reply-To: <52989.patch.f457bdbfdba8@nixpkgs.nixlore.dev>
References: <52989@nixpkgs.nixlore.dev> <52989.patch.f457bdbfdba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52989#discussion_r244497256
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/frogatto/default.nix b/pkgs/games/frogatto/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    categories = "Application;Game;ArcadeGame;";
> +  };
> +in buildEnv rec {
> +  name = "frogatto-${version}";
> +  version = "unstable-2018-12-18";
> +
> +  buildInputs = [ makeWrapper ];
> +  paths = [ engine data desktopItem ];

I don't think `desktopItem` should be here if we're copying it in `postBuild`.
