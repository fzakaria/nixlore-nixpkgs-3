From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM crashes with multiple monitors
Date: Fri, 23 Jun 2017 14:54:38 +0000
Message-ID: <26791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26791
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Edited to reflect further debugging discussed below._

## Issue description

Although all NixOS tests for SDDM pass in a virtual machine, SDDM segfaults when run on a physical machine with multiple monitors and Plasma 5 is enabled. When Plasma is disabled (and consequently, the Breeze SDDM theme) SDDM runs normally. When only one display is present, SDDM also runs normally.

@peterhoeg This issue emerged after the upgrade to Plasma 5.10. Can you reproduce?

## Steps to reproduce

Connect multiple monitors and run `nixos-rebuild` with the following in `/etc/nixos/configuration.nix`:
```.nix
{
  services.xserver = {
    enable = true;
    displayManager.sddm.enable = true;
    desktopManager.plasma5.enable = true;
  };
}
```

## Technical details

* Nix version: 1.11.10
* Nixpkgs version: 0030c6610353b3706fe77d4cce06f1905a4aec43
* Sandboxing enabled: Yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26791
