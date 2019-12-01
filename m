From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: port to python
Date: Sun, 01 Dec 2019 10:23:12 +0000
Message-ID: <73237.rc352334354@nixpkgs.nixlore.dev>
In-Reply-To: <73237.rc352332282@nixpkgs.nixlore.dev>
References: <73237@nixpkgs.nixlore.dev> <73237.rc352332282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73237#discussion_r352334354
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -68,160 +67,180 @@ let
> [...]
> 
>        # Test nixos-option.
> -      $machine->succeed("nixos-option boot.initrd.kernelModules | grep virtio_console");
> -      $machine->succeed("nixos-option boot.initrd.kernelModules | grep 'List of modules'");
> -      $machine->succeed("nixos-option boot.initrd.kernelModules | grep qemu-guest.nix");
> +      machine.succeed("nixos-option boot.initrd.kernelModules | grep virtio_console")
> +      machine.succeed("nixos-option boot.initrd.kernelModules | grep 'List of modules'")
> +      machine.succeed("nixos-option boot.initrd.kernelModules | grep qemu-guest.nix")

true. looks better.
