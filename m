From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Make sure copyKernels enabled if you're using zfs
Date: Thu, 30 Jan 2020 17:23:51 +0000
Message-ID: <78721.rc373085995@nixpkgs.nixlore.dev>
In-Reply-To: <78721.rc372111334@nixpkgs.nixlore.dev>
References: <78721@nixpkgs.nixlore.dev> <78721.rc372111334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78721#discussion_r373085995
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

It could be potentially a breaking change for existing users with small boot partitions - do you think it's okay?

As a kinda data point, I have only 110M used on /boot* with `boot.loader.grub.configurationLimit = 50;` (while default is 100). So, it's a very small amount of data.
