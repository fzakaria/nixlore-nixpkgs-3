From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: handle ide diskInterface properly
Date: Sun, 27 Dec 2026 09:44:24 +0000
Message-ID: <605056.rc5065591543@nixpkgs.nixlore.dev>
In-Reply-To: <605056.patch.69dd5e20a7d7@nixpkgs.nixlore.dev>
References: <605056@nixpkgs.nixlore.dev> <605056.patch.69dd5e20a7d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605056#discussion_r5065591543
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227094424.ol-MWSvnHapiKQJv6Bbhv7bCz7XDF5al40CN95yUhW0@z>

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -106,8 +106,10 @@ let
>        device =
>          if cfg.qemu.diskInterface == "scsi" then
>            "-device lsi53c895a -device scsi-hd,${deviceOpts}"
> +        else if cfg.qemu.diskInterface == "virtio" then
> +          "-device virtio-blk-pci,${deviceOpts}"
>          else

If we keep ide, better to have an `else if` here so we other enum values don't silently fall through.
