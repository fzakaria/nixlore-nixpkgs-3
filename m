From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Wed, 31 Jul 2019 15:04:05 +0000
Message-ID: <58464.rc309272740@nixpkgs.nixlore.dev>
In-Reply-To: <58464.patch.1b3f6f5facc5@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.patch.1b3f6f5facc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r309272740
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
> @@ -0,0 +1,167 @@
> [...]
> +      };
> +      boot = {
> +        growPartition = true;
> +        kernelParams = [ "console=ttyS0" "panic=1" "boot.panic_on_fail" ];
> +        initrd.kernelModules = [ "virtio_scsi" ];
> +        kernelModules = [ "virtio_pci" "virtio_net" ];
> +        loader = {
> +          grub.device = "/dev/sda";

```suggestion
          grub.device = "/dev/vda";
```

All of my droplets have `vda` rather than `sda` so this is required for switch to succeed when installing bootloader updates. Not sure if there are machines where `sda` exists on DO or if this just wasn't tested?
