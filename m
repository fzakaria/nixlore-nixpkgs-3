From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-x11 4.10 kernel patch url is borken
Date: Thu, 11 May 2017 12:25:20 +0000
Message-ID: <25702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25702
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried to update my NixOS and found it fails to fetch a kernel patch required here:
https://github.com/NixOS/nixpkgs/blob/b5c35862896e228305c402c4174720c09c12a8f6/pkgs/os-specific/linux/nvidia-x11/generic.nix#L61

### Steps to reproduce

1. Use nixpkgs version 17.09pre107265.0afb6d789c
2. specify `boot.kernelPackages = pkgs.linuxPackages_4_10` and `services.xserver.videoDrivers = [ "nvidiaBeta" ];` in configuration.nix
3. nixos-rebuild boot

## Technical details

* System: 17.09pre105622.f0fac3b578 (Hummingbird)
* Nixpkgs version: 17.09pre107265.0afb6d789c
* Sandboxing enabled: true

cc @MP2E who added this patch, thank you!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25702
