From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Screen flicker on boot with Nvidia proprietary graphics
Date: Wed, 25 Oct 2017 10:05:49 +0000
Message-ID: <30788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30788
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When booting with `services.xserver.videoDrivers=['nvidia']` the screen does not progress beyond the textual login screen which will flicker and become unresponsice except for ctrl+alt+canc

UPDATE:With `services.xserver.videoDrivers=['nvidia' 'intel']` there is no flicker ,instead it shows only the pointer on a black screen

Those are my graphic cards
```
lspci -k | grep -A 2 -E "(VGA|3D)"
00:02.0 VGA compatible controller: Intel Corporation HD Graphics 5500 (rev 09)
        Subsystem: Hewlett-Packard Company Device 2296
        Kernel driver in use: i915
--
0a:00.0 3D controller: NVIDIA Corporation GM108M [GeForce 840M] (rev ff)
        Kernel modules: nvidiafb, nouveau, nvidia_drm, nvidia
```

### Steps to reproduce

1. Add  `services.xserver.videoDrivers=['nvidia']` to `/etc/nixos/configuration.nix`
2. Run `sudo nixos-rebuilld switch`
3. Reboot


## Technical details

* System: 18.03pre118381.4068703502 (Impala)
* Nix version:nix-env (Nix) 1.12pre5663_c7af84ce
* Nixpkgs version: "18.03pre118381.4068703502"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30788
