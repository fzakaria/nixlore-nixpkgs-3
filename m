From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Sat, 16 Jun 2018 09:01:38 +0000
Message-ID: <42087.rc195898520@nixpkgs.nixlore.dev>
In-Reply-To: <42087.patch.312e3bad86e0@nixpkgs.nixlore.dev>
References: <42087@nixpkgs.nixlore.dev> <42087.patch.312e3bad86e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42087#discussion_r195898520
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -393,7 +393,13 @@ in
> [...]
> -              ("$zpool_cmd" list "${pool}" >/dev/null) || "$zpool_cmd" import -d ${cfgZfs.devNodes} -N ${optionalString cfgZfs.forceImportAll "-f"} "${pool}"
> +              echo -n "importing ZFS pool \"${pool}\"..."
> +              "$zpool_cmd" list "${pool}" >/dev/null 2>/dev/null && exit
> +              for trial in `seq 1 60`; do
> +                "$zpool_cmd" import -d ${cfgZfs.devNodes} -N ${optionalString cfgZfs.forceImportAll "-f"} "${pool}" && break
> +                sleep 1
> +              done
> +              echo "Successfully imported ${pool}"

It will print "Successfully" even if the import fails :)
