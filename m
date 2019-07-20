From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix the vmWithBootloader attribute of nixos
Date: Sat, 20 Jul 2019 23:42:54 +0000
Message-ID: <65133.rc305596841@nixpkgs.nixlore.dev>
In-Reply-To: <65133.patch.9e8d1bf381b7@nixpkgs.nixlore.dev>
References: <65133@nixpkgs.nixlore.dev> <65133.patch.9e8d1bf381b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65133#discussion_r305596841
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -172,6 +175,7 @@ let
>            # This is needed for GRUB 0.97, which doesn't know about virtio devices.
>            mkdir /boot/grub
>            echo '(hd0) /dev/vda' > /boot/grub/device.map
> +          ln -sv /dev/vda /dev/sda

Could we add a comment explaining why this is required?

Additionally, are there situations where VMs would need `/dev/sd[^a]` to be available?
