From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Wed, 20 Jun 2018 14:12:37 +0000
Message-ID: <42269.rc196794893@nixpkgs.nixlore.dev>
In-Reply-To: <42269.rc196705697@nixpkgs.nixlore.dev>
References: <42269@nixpkgs.nixlore.dev> <42269.rc196705697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42269#discussion_r196794893
X-GitHub-Login: Baughn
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

Most likely. I'm going to call this defensive coding; no matter what happens, we won't claim the pool is successfully imported if it isn't.
