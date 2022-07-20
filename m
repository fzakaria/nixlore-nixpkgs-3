From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: automatically create the .snapshots subvolume with correct permissions
Date: Wed, 20 Jul 2022 16:21:12 +0000
Message-ID: <78046.rc925814040@nixpkgs.nixlore.dev>
In-Reply-To: <78046.rc924755920@nixpkgs.nixlore.dev>
References: <78046@nixpkgs.nixlore.dev> <78046.rc924755920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78046#discussion_r925814040
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -131,6 +153,22 @@ in
> [...]
> +                optionalString (acl != "") "a /.snapshots - - - - ${acl}"
> +            );
> +            cmd = cfg: "systemd-tmpfiles --create --root ${cfg.subvolume} ${builtins.toFile "snapper-subvolume-setup.conf" (config cfg)}";
> +          in
> +          lib.concatStringsSep "\n" (lib.mapAttrsToList (name: cfg: cmd cfg) cfg.configs);
> +          wantedBy = [ "multi-user.target" ];
> +        };
> +

because `v` creates a directory instead of a submodule if / is not btrfs. So it is required to the --root argument to systemd-tmpfiles.

The alternative is to hack an idempotent wrapper around btrfs submodule create.
