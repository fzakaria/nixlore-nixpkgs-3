From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tasks/btrfs: add services.btrfs.autoScrub
Date: Sat, 09 Dec 2017 14:57:18 +0000
Message-ID: <32496.rc155924405@nixpkgs.nixlore.dev>
In-Reply-To: <32496.rc155917243@nixpkgs.nixlore.dev>
References: <32496@nixpkgs.nixlore.dev> <32496.rc155917243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32496#discussion_r155924405
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
> @@ -31,5 +68,56 @@ in
>        ''
>          btrfs device scan
>        '';
> -  };
> +    }
> +    // mkIf cfgScrub.enable {

This indeed broke my initrd, as I discovered on booting today, argh. 🤦‍ You're totally right.

I updated it to use `mkMerge` in a similar way to what the zfs module does, now I see why they're doing it that way.
