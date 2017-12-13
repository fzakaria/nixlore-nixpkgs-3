From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tasks/btrfs: add services.btrfs.autoScrub
Date: Wed, 13 Dec 2017 06:14:48 +0000
Message-ID: <32496.rc156571729@nixpkgs.nixlore.dev>
In-Reply-To: <32496.rc156210913@nixpkgs.nixlore.dev>
References: <32496@nixpkgs.nixlore.dev> <32496.rc156210913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32496#discussion_r156571729
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
> @@ -1,35 +1,130 @@
> [...]
> +      # This will yield duplicated units if the user mounts a filesystem multiple times
> +      # or additionally mounts subvolumes, but going the other way around via devices would
> +      # yield duplicated units when a filesystem spans multiple devices.
> +      # This way around seems like the more sensible default.
> +      services.btrfs.autoScrub.fileSystems = mkDefault (mapAttrsToList (name: fs: fs.mountPoint)
> +      (filterAttrs (name: fs: fs.fsType == "btrfs") config.fileSystems));
> +
> +      # did not manage to do it via the usual btrfs-scrub@.timer/.service

Hm, alright, well I guess this can be rectified later.
