From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Thu, 21 Mar 2019 12:33:56 +0000
Message-ID: <56265.rc267735124@nixpkgs.nixlore.dev>
In-Reply-To: <56265.rc267020491@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev> <56265.rc267020491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#discussion_r267735124
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -158,18 +158,18 @@ in {
>        };
>      };
>  
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.dataDir}' - ${cfg.user} ${cfg.group} - -"
> +      "d '${cfg.playlistDirectory}' - ${cfg.user} ${cfg.group} - -"
> +    ];

> What happens if a StateDirectory is given an absolute path?

According to `man 5 systemd.exec` this is not intended/supported (i.e. even if it does work we should not rely on it):
> The specified directory names must be relative, and may not include "..".

Which is unfortunate as it would be a nice solution together with `StateDirectoryMode=` IMO.

I'm also a bit concerned about having all rules in `/etc/tmpfiles.d/nixos.conf` (which makes the mapping between `tmpfiles` and the unit file difficult in both directions).
