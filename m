From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Tue, 19 Jun 2018 20:41:22 +0000
Message-ID: <42269.rc196570792@nixpkgs.nixlore.dev>
In-Reply-To: <42269.rc196559406@nixpkgs.nixlore.dev>
References: <42269@nixpkgs.nixlore.dev> <42269.rc196559406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42269#discussion_r196570792
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -58,6 +58,26 @@ let
>  
>    snapshotNames = [ "frequent" "hourly" "daily" "weekly" "monthly" ];
>  
> +  importLib = {pool, cfgZfs}: ''
> +    zpool_cmd="${packages.zfsUser}/sbin/zpool"
> +    awk_cmd="${pkgs.gawk}/bin/awk"

...false, again. I'll get back to this when I'm more awake, but it happens independently of the awk selection.
