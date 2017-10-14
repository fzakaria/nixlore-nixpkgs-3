From: "bmabsout" <bmabsout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireless interface not showing up for ralink usb
Date: Sat, 14 Oct 2017 20:45:44 +0000
Message-ID: <30422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30422
X-GitHub-Login: bmabsout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a ralink rt5370 wireless usb adapter. 
the interface does not show up in `ifconfig -a` nor in `iw dev`
i tried setting
```
hardware.enableAllFirmware = true;
hardware.enableRedistributableFirmware = true;
boot.kernelModules = [ "rt2800usb" ];
```
after that when I `lsmod | grep rt2800` it shows up but the interface still doesn't.
if i `modinfo rt2800usb | grep 5370` nothing gets returned meaning the 5370 driver is disabled in nixos's kernel config?

## Technical details

* System: NixOS: 17.09.1535.1fdca25ee8 (Hummingbird)
* Nix version: 1.11.15
* Nixpkgs version: 17.09.1535.1fdca25ee8
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30422
