From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Jellyfin module
Date: Mon, 22 Apr 2019 23:21:07 +0000
Message-ID: <59465.rc277470779@nixpkgs.nixlore.dev>
In-Reply-To: <59465.rc276324807@nixpkgs.nixlore.dev>
References: <59465@nixpkgs.nixlore.dev> <59465.rc276324807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59465#discussion_r277470779
X-GitHub-Login: infinisil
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

@minijackson The warning will only appear if the uid/gid tries to be changed, which won't happen under normal circumstances.

If people are worried about the service becoming unfunctional due to permissions after a reinstall (which btw will only happen if you forget to restore /var/lib/nixos, which you should do because of this anyways), you can make the service fix the permissions on startup if they're not correct, which [`StateDirectory` does already](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#RuntimeDirectory=):

> If the specified directories already exist and their owning user or group do not match the configured ones, all files and directories below the specified directories as well as the directories themselves will have their file ownership recursively changed to match what is configured.

Static uid/gid's should be avoided because if you look a bit further down in `ids.nix`, you'll see this little comment:

https://github.com/NixOS/nixpkgs/blob/ed569c149267f7ab3e508de92939257d29bd2dfe/nixos/modules/misc/ids.nix#L340-L343

So we have about 85 static uid/gid's left because everybody's been adding them here over the past years. In *some* circumstances like services that span across multiple machines and mount filesystems or whatever, static uid/gid's might indeed be needed, so we should keep these available for such services.

In theory we could extend this range, but then we'd have to use id's above 30000 or so (if possible at all), because everything else is already reserved, see https://github.com/NixOS/nixpkgs/blob/a0bb3dd8ac4fb1e0c5fa4b897b97b7b5e79a5f31/nixos/modules/programs/shadow.nix#L13-L16
