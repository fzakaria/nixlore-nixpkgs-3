From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keyboard stopped working in init ramdisk
Date: Mon, 23 Dec 2013 17:12:18 +0000
Message-ID: <1405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1405
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use a LUKS-encrypted root partition, which means that the init ram disk asks me for a pass phrase to mount the root disk for booting. Unfortunately, my keyboard no longer works in the init ram disk. This happened within the last 100 commits or so, but I'm not sure what caused it. The symptons are easy to describe: the machine boots just fine up to the point where it asks for my pass phrase, and then no amount of typing and/or hitting Enter does have any effect.

I observed this with both an external USB keyboard (on my workstation) and a built-in keyboard (on my laptop).

Does anyone have any idea how to debug this? My `hardware-configuration.nix` file says:

```
  boot.initrd.kernelModules = [ "xhci_hcd" "ehci_pci" "ahci" "usb_storage" ];
  boot.kernelModules = [ "kvm-intel" ];
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1405
