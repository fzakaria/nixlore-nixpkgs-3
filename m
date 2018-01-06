From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64 support on Jetson TX1
Date: Sat, 06 Jan 2018 20:41:28 +0000
Message-ID: <27602.c355774864@nixpkgs.nixlore.dev>
In-Reply-To: <27602@nixpkgs.nixlore.dev>
References: <27602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27602#issuecomment-355774864
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Sorry, somehow this issue fell through the cracks. I have been running NixOS beautifully on a Jetson TX1 for several months, with this bit of configuration:

```
# Configuration common to Jetson TX1 hosts.

{ config, lib, pkgs, ... }:

{
   nixpkgs.system = "aarch64-linux";

   hardware.enableAllFirmware = true;

   boot.loader.grub.enable = false;
   boot.loader.generic-extlinux-compatible.enable = true;

   boot.kernelPackages = pkgs.linuxPackages_4_14;

   boot.initrd.availableKernelModules = [ "ahci_tegra" "nvme" ];

   # Manual doesn't currently evaluate on ARM
   services.nixosManual.enable = false;
}
```

All 4 CPUs are visible, and the `nouveau` driver is not loaded if you use the stock NVIDIA `u-boot`. (However, at this point my board is about a year old and I cannot say what the behavior will be with newer boards.)

From my perspective, this issue can be closed. However, it might be a good idea to get someone with "pristine" Jetson TX1 hardware to grab @Dezgeg's latest installer and try to reproduce what I've done, so that we know it will work out of the box, before closing it.

One last note -- the TX1 is nice, but the TX2 is even nicer, and last I tried, I still could not get that to boot NixOS. I will try again in the next few days and open an issue for that particular board.
