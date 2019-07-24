From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix the vmWithBootloader attribute of nixos
Date: Wed, 24 Jul 2019 03:02:16 +0000
Message-ID: <65133.rc306610727@nixpkgs.nixlore.dev>
In-Reply-To: <65133.rc305596841@nixpkgs.nixlore.dev>
References: <65133@nixpkgs.nixlore.dev> <65133.rc305596841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65133#discussion_r306610727
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -172,6 +175,7 @@ let
>            # This is needed for GRUB 0.97, which doesn't know about virtio devices.
>            mkdir /boot/grub
>            echo '(hd0) /dev/vda' > /boot/grub/device.map
> +          ln -sv /dev/vda /dev/sda

when using the `ide` backend it configures the grub device to `/dev/sda`
but the initial vm when installing the bootloader is still using `virtio` (an existing bug that i'm not fixing), so it only has `vda` and `grub-install` fails
