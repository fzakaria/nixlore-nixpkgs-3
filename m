From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Tue, 19 Jun 2018 20:09:02 +0000
Message-ID: <42269.rc196561119@nixpkgs.nixlore.dev>
In-Reply-To: <42269.rc196559406@nixpkgs.nixlore.dev>
References: <42269@nixpkgs.nixlore.dev> <42269.rc196559406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42269#discussion_r196561119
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

Now there's an idea.

Well, it worked, but it didn't affect the closure size. I'm starting to wonder if there's a spurious dependency from the scripting, somehow.
