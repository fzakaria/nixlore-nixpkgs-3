From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Make sure copyKernels enabled if you're using zfs
Date: Mon, 03 Feb 2020 23:56:02 +0000
Message-ID: <78721.rc374408300@nixpkgs.nixlore.dev>
In-Reply-To: <78721.rc372111334@nixpkgs.nixlore.dev>
References: <78721@nixpkgs.nixlore.dev> <78721.rc372111334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78721#discussion_r374408300
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -365,6 +365,10 @@ in
>            assertion = config.networking.hostId != null;
>            message = "ZFS requires networking.hostId to be set";
>          }
> +        {
> +          assertion = !config.boot.loader.grub.enable || config.boot.loader.grub.copyKernels;
> +          message = "ZFS requires boot.loader.grub.copyKernels to be enabled";
> +        }

@Infinisil @Ma27 
It seems that due to the zfs enabled by default, there is no way to do a safe assertion (or I understand it in a wrong way). Right now, this assertion will basically mean that anyone who's using grub will need copyKernels to be enabled as well.

On the other hand, I searched a bit dipper and found that copyKernels will be effectively forced if  /nix/store and boot path are on different filesystems [0]. Seems like it should be enough, but it makes copyKernels kind of impure.

[0] https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/grub/install-grub.pl#L83-L88
