From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Only one monitor is working when one is plugged into CPU (Intel) the other into GPU (AMD)
Date: Sat, 11 Mar 2017 13:54:25 +0000
Message-ID: <23744.c285868118@nixpkgs.nixlore.dev>
In-Reply-To: <23744@nixpkgs.nixlore.dev>
References: <23744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23744#issuecomment-285868118
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ikervagyok 

hardware-configuration.nix
```
  boot.initrd.availableKernelModules = [ "xhci_pci" "ehci_pci" "ahci" "usbhid" "usb_storage" "sd_mod" ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];

```

configuration.nix
  ```
services.xserver.enable = true;
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome3.enable = true;

```

And I should have compared the loaded kernel modules, will do so soon.
