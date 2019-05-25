From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amdgpu driver with newest kernel has no display at all
Date: Sat, 25 May 2019 15:36:41 +0000
Message-ID: <44183.c495927327@nixpkgs.nixlore.dev>
In-Reply-To: <44183@nixpkgs.nixlore.dev>
References: <44183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44183#issuecomment-495927327
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AMD R7 250.

I tried again today and finally got this to work! Thanks for all the suggestions, not actually sure what the issue was though.

In my hardware-configuration.nix:
```
  hardware.enableRedistributableFirmware = true;
  boot.initrd.availableKernelModules = [ "nvme" "xhci_pci" "ahci" "usbhid" "sd_mod" ];
  boot.kernelModules = [ "kvm-amd" "fuse"];
   boot.kernelParams = [
   "radeon.si_support=0"
   "amdgpu.si_support=1"
   "amdgpu.dc=1"
   ];
  boot.extraModulePackages = [ ];
  #boot.kernelPackages = pkgs.linuxPackages_4_19;
  boot.kernelPackages = pkgs.linuxPackages_latest;
```

Using the `amdgpu` driver.

Kernel:
```
uname -a
Linux nixos 5.1.3 #1-NixOS SMP Thu May 16 17:35:40 UTC 2019 x86_64 GNU/Linux
```
