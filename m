From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timesyncd: run migration even if stateVersion is unset
Date: Mon, 19 Aug 2019 21:20:27 +0000
Message-ID: <66982.rc315416739@nixpkgs.nixlore.dev>
In-Reply-To: <66982.patch.8d80b3c9d929@nixpkgs.nixlore.dev>
References: <66982@nixpkgs.nixlore.dev> <66982.patch.8d80b3c9d929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66982#discussion_r315416739
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/timesyncd.nix b/nixos/modules/system/boot/timesyncd.nix
> @@ -40,7 +40,7 @@ with lib;
>      users.users.systemd-timesync.uid = config.ids.uids.systemd-timesync;
>      users.groups.systemd-timesync.gid = config.ids.gids.systemd-timesync;
>  
> -    system.activationScripts.systemd-timesyncd-migration = mkIf (versionOlder config.system.stateVersion "19.09") ''
> +    system.activationScripts.systemd-timesyncd-migration = mkIf ((versionOlder config.system.stateVersion "19.09") || !(config.system ? stateVersion)) ''

This can't work, `stateVersion` is always set because it has a default, and even if it wouldn't be always set `config.system ? stateVersion` would still always be `true`.
