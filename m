From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: port to python
Date: Sun, 01 Dec 2019 09:47:45 +0000
Message-ID: <73237.rc352332282@nixpkgs.nixlore.dev>
In-Reply-To: <73237.patch.d07ba9b7be87@nixpkgs.nixlore.dev>
References: <73237@nixpkgs.nixlore.dev> <73237.patch.d07ba9b7be87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73237#discussion_r352332282
X-GitHub-Login: tfc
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

why not:

```python
modules = machine.succeed("nixos-option boot.initrd.kernelModules")
for line in "virtio_console", "List of modules", "qemu-guest.nix":
   assert line in modules
```
