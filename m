From: "marvin-meller" <marvin-meller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/factorio: add extraSettings and package options
Date: Mon, 21 Sep 2020 16:25:10 +0000
Message-ID: <77478.rc492190553@nixpkgs.nixlore.dev>
In-Reply-To: <77478.rc365500051@nixpkgs.nixlore.dev>
References: <77478@nixpkgs.nixlore.dev> <77478.rc365500051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77478#discussion_r492190553
X-GitHub-Login: marvin-meller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
> @@ -37,7 +36,7 @@ let
>      only_admins_can_pause_the_game = true;
>      autosave_only_on_server = true;
>      admins = [];
> -  };
> +  } // cfg.extraSettings;

I wanted to create a factorio server with `services.factorio` and everything worked straight away. However, I can't make myself an admin, not even when I delete the state directory and restart the service with `extraConfig = { admins = [ "username" ] }` in place. Is `extraConfig` currently broken or am I doing something wrong? As far as I see it's generally not possible to connect a TTY to the server and run `/promote <username>`.
