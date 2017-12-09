From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tasks/btrfs: add services.btrfs.autoScrub
Date: Sat, 09 Dec 2017 09:12:46 +0000
Message-ID: <32496.rc155917113@nixpkgs.nixlore.dev>
In-Reply-To: <32496.patch.fc2159335287@nixpkgs.nixlore.dev>
References: <32496@nixpkgs.nixlore.dev> <32496.patch.fc2159335287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32496#discussion_r155917113
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
> @@ -31,5 +68,56 @@ in
> [...]
> +            If 'services.btrfs.autoScrub' is enabled, you need to have at least one
> +            btrfs file system mounted via 'fileSystems' or specify a list manually
> +            in 'services.btrfs.autoScrub.fileSystems'.
> +          '';
> +        }
> +      ];
> +
> +      # This will yield duplicated units when If the user mounts a filesystem multiple times

This comment seems a bit strange here: "… units when If the user …"
