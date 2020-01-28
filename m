From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Make sure copyKernels enabled if you're using zfs
Date: Tue, 28 Jan 2020 23:13:31 +0000
Message-ID: <78721.rc372111334@nixpkgs.nixlore.dev>
In-Reply-To: <78721.patch.bc5ebd0bc5d7@nixpkgs.nixlore.dev>
References: <78721@nixpkgs.nixlore.dev> <78721.patch.bc5ebd0bc5d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78721#discussion_r372111334
X-GitHub-Login: infinisil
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

I don't think this needs to be an assertion. Just setting `copyKernels` to `true` if grub is enabled shouldn't be a problem.
