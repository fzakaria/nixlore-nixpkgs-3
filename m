From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Factorio update
Date: Mon, 23 Jan 2017 15:25:14 +0000
Message-ID: <22032.rc97340728@nixpkgs.nixlore.dev>
In-Reply-To: <22032.patch.d78f684656d7@nixpkgs.nixlore.dev>
References: <22032@nixpkgs.nixlore.dev> <22032.patch.d78f684656d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22032#discussion_r97340728
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
> @@ -120,6 +201,7 @@ in
>            "--config=${cfg.configFile}"
>            "--port=${toString cfg.port}"
>            "--start-server=${mkSavePath cfg.saveName}"
> +          "--server-settings=${serverSettingsFile}"
>            (optionalString (cfg.mods != []) "--mod-directory=${modDir}")
>            (optionalString (cfg.autosave-interval != null) "--autosave-interval ${toString cfg.autosave-interval}")

`autosave-interval` shouldn't need to go on cmdline if it's in the config file. Does the config file support changing the mod directory as well? If so, that can move there as well.
