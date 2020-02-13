From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Make sure copyKernels enabled if you're using zfs
Date: Thu, 13 Feb 2020 20:46:32 +0000
Message-ID: <78721.rc379109407@nixpkgs.nixlore.dev>
In-Reply-To: <78721.rc372111334@nixpkgs.nixlore.dev>
References: <78721@nixpkgs.nixlore.dev> <78721.rc372111334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78721#discussion_r379109407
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

@chkno that's a good idea. Probably checking the root fs is enough as if it's zfs we should be already copying kernels as well as /boot doesn't always exist (for example, I have /boot[1-6]). I'll try a few different options and see how it'll work.
