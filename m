From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Sat, 16 Jun 2018 07:53:24 +0000
Message-ID: <42087.rc195897327@nixpkgs.nixlore.dev>
In-Reply-To: <42087.patch.312e3bad86e0@nixpkgs.nixlore.dev>
References: <42087@nixpkgs.nixlore.dev> <42087.patch.312e3bad86e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42087#discussion_r195897327
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -393,7 +393,13 @@ in
>              };
>              script = ''
>                zpool_cmd="${packages.zfsUser}/sbin/zpool"
> -              ("$zpool_cmd" list "${pool}" >/dev/null) || "$zpool_cmd" import -d ${cfgZfs.devNodes} -N ${optionalString cfgZfs.forceImportAll "-f"} "${pool}"
> +              echo -n "importing ZFS pool \"${pool}\"..."
> +              "$zpool_cmd" list "${pool}" >/dev/null 2>/dev/null && exit
> +              for trial in `seq 1 60`; do

There should be a comment here, why this is a loop.
