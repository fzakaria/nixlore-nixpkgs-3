From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Tue, 19 Jun 2018 20:31:19 +0000
Message-ID: <42269.rc196567482@nixpkgs.nixlore.dev>
In-Reply-To: <42269.rc196559406@nixpkgs.nixlore.dev>
References: <42269@nixpkgs.nixlore.dev> <42269.rc196559406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42269#discussion_r196567482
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

...false. It seems I'm getting too sleepy for this, as I forgot to `git commit`.

Swapping to busybox awk fixes the closure size... though it doesn't tell me why that was a problem to begin with.
