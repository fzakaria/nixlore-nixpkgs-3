From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bumblebee never disables discrete graphics card
Date: Tue, 01 Nov 2016 06:31:00 +0000
Message-ID: <20047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20047
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Bumblebee can't unload nvidia modules and disable discrete graphics card.

### Steps to reproduce

Enable Bumblebee and test:
```
optirun --status
Bumblebee status: Ready (3.2.1). X inactive. Discrete video card is on.
```
```
systemctl status bumblebeed
● bumblebeed.service - Bumblebee Hybrid Graphics Switcher
   Loaded: loaded (/nix/store/rg2i9rng2ypikimdxcw5g0d1gajbv1aq-unit-bumblebeed.service/bumblebeed.service; bad; vendor preset: enabled)
   Active: active (running) since Вт 2016-11-01 09:21:30 MSK; 7min ago
 Main PID: 9371 (.bumblebeed-wra)
    Tasks: 1 (limit: 4915)
   CGroup: /system.slice/bumblebeed.service
           └─9371 /nix/store/cra1ch3b441bi7xkmgn093587jvhizq3-bumblebee-3.2.1/bin/bumblebeed --use-syslog -g wheel --driver nvidia

...
ноя 01 09:22:06 nixos bumblebeed[9371]: rmmod: ERROR: Module nvidia is in use by: nvidia_modeset
ноя 01 09:22:09 nixos bumblebeed[9371]: Unloading nvidia driver timed out.
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20047
