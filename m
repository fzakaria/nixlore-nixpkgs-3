From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Wed, 20 Jun 2018 09:17:44 +0000
Message-ID: <42269.rc196704089@nixpkgs.nixlore.dev>
In-Reply-To: <42269.patch.cfd8c4ee88fe@nixpkgs.nixlore.dev>
References: <42269@nixpkgs.nixlore.dev> <42269.patch.cfd8c4ee88fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42269#discussion_r196704089
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -335,19 +353,24 @@ in
> [...]
> +            inherit pool cfgZfs;
> +          }) + ''
>              echo -n "importing root ZFS pool \"${pool}\"..."
> -            trial=0
> -            until msg="$(zpool import -d ${cfgZfs.devNodes} -N $ZFS_FORCE '${pool}' 2>&1)"; do
> -              sleep 0.25
> +            # Loop across the import until it succeeds, because the devices needed may not be discovered yet.
> +            imported && exit

This is not an independent script. I don't think `exit` is a good choice here it may interfere with other commands later in this file.
