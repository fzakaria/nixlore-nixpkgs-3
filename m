From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: handle ide diskInterface properly
Date: Sun, 27 Dec 2026 15:19:33 +0000
Message-ID: <605056.rc5066997023@nixpkgs.nixlore.dev>
In-Reply-To: <605056.rc5065591543@nixpkgs.nixlore.dev>
References: <605056@nixpkgs.nixlore.dev> <605056.rc5065591543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605056#discussion_r5066997023
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -106,8 +106,10 @@ let
>        device =
>          if cfg.qemu.diskInterface == "scsi" then
>            "-device lsi53c895a -device scsi-hd,${deviceOpts}"
> +        else if cfg.qemu.diskInterface == "virtio" then
> +          "-device virtio-blk-pci,${deviceOpts}"
>          else

Good idea, I've added a throw for the unhandled enum value which results in
```
error: Missing -device implementation for config.qemu.diskInterface=test
```
if `test` interface is added w/o implementation.
