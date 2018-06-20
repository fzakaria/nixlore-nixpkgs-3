From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Wed, 20 Jun 2018 14:15:08 +0000
Message-ID: <42269.rc196795833@nixpkgs.nixlore.dev>
In-Reply-To: <42269.rc196706546@nixpkgs.nixlore.dev>
References: <42269@nixpkgs.nixlore.dev> <42269.rc196706546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42269#discussion_r196795833
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -391,9 +414,24 @@ in
> [...]
> +              imported && exit
> +              echo -n "importing ZFS pool \"${pool}\"..."
> +              # Loop across the import until it succeeds, because the devices needed may not be discovered yet.
> +              for trial in `seq 1 60`; do
> +                ready && import && break
> +                sleep 1
> +              done
> +              imported || import  # Try one last time, e.g. to import a degraded pool.

It isn't tried in the same way. "ready && import" would only import the pool if *every* device is available, i.e. it's in state ONLINE and not state DEGRADED.

The unconditional import at the end will fail if it's in state FAULTED or MISSING, of course, but not if it's DEGRADED. That's a feature: The system will still boot if one or two devices are missing, just not as quickly. But we don't want it to import the pool in a degraded state if it can avoid that by waiting another few seconds.
