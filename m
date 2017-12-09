From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tasks/btrfs: add services.btrfs.autoScrub
Date: Sat, 09 Dec 2017 14:41:27 +0000
Message-ID: <32496.rc155924110@nixpkgs.nixlore.dev>
In-Reply-To: <32496.rc155917113@nixpkgs.nixlore.dev>
References: <32496@nixpkgs.nixlore.dev> <32496.rc155917113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32496#discussion_r155924110
X-GitHub-Login: florianjacob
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

Thanks for the hint!
