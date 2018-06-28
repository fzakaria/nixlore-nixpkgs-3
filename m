From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/zfs: load encryption keys for all pools
Date: Thu, 28 Jun 2018 10:08:35 +0000
Message-ID: <41846.rc198787945@nixpkgs.nixlore.dev>
In-Reply-To: <41846.patch.81a8baf449f8@nixpkgs.nixlore.dev>
References: <41846@nixpkgs.nixlore.dev> <41846.patch.81a8baf449f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41846#discussion_r198787945
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -397,9 +397,8 @@ in
>              };
>              script = ''
>                zpool_cmd="${packages.zfsUser}/sbin/zpool"
> -              zfs_cmd="${packages.zfsUser}/sbin/zfs"
>                ("$zpool_cmd" list "${pool}" >/dev/null) || "$zpool_cmd" import -d ${cfgZfs.devNodes} -N ${optionalString cfgZfs.forceImportAll "-f"} "${pool}"

This should be improved, but will be overwritten by #42269 anyway :-)
