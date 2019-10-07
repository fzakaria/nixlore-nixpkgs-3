From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/zfs: only enable trim if zfs is enabled
Date: Mon, 07 Oct 2019 10:11:29 +0000
Message-ID: <70601.rc331940799@nixpkgs.nixlore.dev>
In-Reply-To: <70601.patch.9a8946760684@nixpkgs.nixlore.dev>
References: <70601@nixpkgs.nixlore.dev> <70601.patch.9a8946760684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70601#discussion_r331940799
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -552,15 +552,13 @@ in
> [...]
>          description = "ZFS pools trim";
>          after = [ "zfs-import.target" ];
>          path = [ packages.zfsUser ];
>          startAt = cfgTrim.interval;
> -        script = ''
> -          zpool list -H -o name | xargs -n1 zpool trim
> -        '';
> +        ExecStart = "${pkgs.runtimeShell} -c 'zpool list -H -o name | xargs --no-run-if-empty -n1 zpool trim'";

Should be serviceConfig.ExecStart.
