From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/factorio: add extraSettings and package options
Date: Sat, 11 Jan 2020 04:59:13 +0000
Message-ID: <77478.rc365500051@nixpkgs.nixlore.dev>
In-Reply-To: <77478.patch.637d7a5db992@nixpkgs.nixlore.dev>
References: <77478@nixpkgs.nixlore.dev> <77478.patch.637d7a5db992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77478#discussion_r365500051
X-GitHub-Login: jonringer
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

instead of adding an option to override all of the other configuration, why don't you extend the current options to include admins and others.

Also, you should probably be using something like mkMerge to ensure that the keys are gracefully composed.
