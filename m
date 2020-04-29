From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub efi fails on latest nixos-unstable
Date: Wed, 29 Apr 2020 13:18:06 +0000
Message-ID: <61718.c621198581@nixpkgs.nixlore.dev>
In-Reply-To: <61718@nixpkgs.nixlore.dev>
References: <61718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61718#issuecomment-621198581
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do confirm that grub2 2.04 boots NixOS in the following scenario:
* `nixos-version`: 19.09.1320.4ad6f1404a8
* 
   ```nix
   {
     boot.loader.systemd-boot.enable = false;
     boot.loader.efi.efiSysMountPoint = "/boot/efi";
     boot.loader.efi.canTouchEfiVariables = false;
     boot.loader.grub.efiInstallAsRemovable = true;
     boot.loader.grub.device = "nodev";
   }
   ```
* **zstd** btrfs compression affected files: `init`, `initrd`
* packageOverrides: grub2 from [unstable](https://github.com/nixos/nixpkgs/archive/3b6539896b0721c3473fe86f00811b74ad560ba0.tar.gz)

Notably, I was unable to boot with grub2 2.02 until adding the override. _`zstd` compression support appeared in grub2 2.04._
