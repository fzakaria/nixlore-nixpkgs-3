From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support AMD Radeon RX 480 Polaris
Date: Thu, 25 Aug 2016 14:13:57 +0000
Message-ID: <17991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17991
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As [reported elsewhere](https://www.phoronix.com/scan.php?page=news_item&px=AMD-Open-Sourced-Polaris), this recently released graphics card already has upstream driver support in Mesa, LLVM, and the kernel. I'm collecting the required changes and upgrades that are required to add support in NixOS here.
- [x] Linux >= 4.7
- [x] Mesa >= 12: this is already in staging, see #17957
- [x] LLVM >= 3.9, see #18007 
- [x] Switch Mesa to LLVM 3.9
- [x] Set `DRM_AMD_POWERPLAY=y` in kernel config, see #18005
- [x] ~~Figure out why plymouth fails in staging.~~ No idea what happened, I did not even have plymouth enabled.

Then it should work with the following configuration:

``` nix
{ boot.kernelPackages = pkgs.linuxPackages_4_7;
  services.xserver.videoDrivers = [ "amdgpu" ]; }
```

(The radeon kernel module does not need to blacklisted as we have a nixos module that adds it the blacklist when amdgpu is used as an xorg driver.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17991
