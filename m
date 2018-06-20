From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Wed, 20 Jun 2018 09:22:37 +0000
Message-ID: <42269.rc196705697@nixpkgs.nixlore.dev>
In-Reply-To: <42269.patch.cfd8c4ee88fe@nixpkgs.nixlore.dev>
References: <42269@nixpkgs.nixlore.dev> <42269.patch.cfd8c4ee88fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42269#discussion_r196705697
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -391,9 +414,24 @@ in
> [...]
> +              echo -n "importing ZFS pool \"${pool}\"..."
> +              # Loop across the import until it succeeds, because the devices needed may not be discovered yet.
> +              for trial in `seq 1 60`; do
> +                ready && import && break
> +                sleep 1
> +              done
> +              imported || import  # Try one last time, e.g. to import a degraded pool.
> +              if imported; then

What is the return value of `zpool import` in case of an failure? Should the script not already exit before it reaches this line?
