From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Jellyfin module
Date: Sun, 21 Apr 2019 12:14:57 +0000
Message-ID: <59465.rc277165582@nixpkgs.nixlore.dev>
In-Reply-To: <59465.rc276324807@nixpkgs.nixlore.dev>
References: <59465@nixpkgs.nixlore.dev> <59465.rc276324807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59465#discussion_r277165582
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -0,0 +1,59 @@
> [...]
> +        Restart = "on-failure";
> +      };
> +    };
> +
> +    users.users = mkIf (cfg.user == "jellyfin") {
> +      jellyfin = {
> +        group = cfg.group;
> +        uid = config.ids.uids.jellyfin;

also Jellyfin (like Emby) can create files in the library folders like NFO and pictures. And while uid or gid doesn't change across rebuilds it might change after a reinstall (on a new disk for example) or if the module is disabled and re-enabled later.
