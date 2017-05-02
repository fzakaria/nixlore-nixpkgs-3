From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS option boot.extraModprobeConfig not avaible in initrd
Date: Tue, 02 May 2017 20:13:19 +0000
Message-ID: <25456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25456
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I want to pass options to the kernel module hid_apple by setting the appropriated string to NixOS option _boot.extraModprobeConfig_. This configuration is not taken into account, because the module is loaded during first stage boot phase.

## Technical details
in _nixos/modules/system/boot/stage-1.nix_ definition of initialRamdisk misses object /etc/modprobe.d/nixos.conf

Is there a reason, why it is not available in initrd?

* System: NixOS: 17.03.1082.4aab5c5798 (Gorilla)
* Nix version: 1.11.8
* Nixpkgs version: 17.03.1082.4aab5c5798

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25456
