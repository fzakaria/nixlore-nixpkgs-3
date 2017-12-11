From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tasks/btrfs: add services.btrfs.autoScrub
Date: Mon, 11 Dec 2017 21:55:20 +0000
Message-ID: <32496.rc156210913@nixpkgs.nixlore.dev>
In-Reply-To: <32496.patch.fc2159335287@nixpkgs.nixlore.dev>
References: <32496@nixpkgs.nixlore.dev> <32496.patch.fc2159335287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32496#discussion_r156210913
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

I'm curious, what issues did you encounter using the template units?
