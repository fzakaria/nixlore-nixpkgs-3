From: "epage" <epage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `hardware.enableAllFirmware` fails due to bad apple link when installing facetimehd firmware
Date: Wed, 13 Nov 2019 23:18:48 +0000
Message-ID: <73368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73368
X-GitHub-Login: epage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm starting my first install of NixOS and have unfree packages enabled in my configuration.nix along with enableAllFirmware

Whats weird is this isn't causing my config's CI to fail
https://github.com/epage/nixos-config/blob/master/.travis.yml

**To Reproduce**
Steps to reproduce the behavior:
1. Use `machines/ati.nix` from https://github.com/epage/nixos-config
2. Run `nixos-install`
3. See failure

**Expected behavior**
It should just work

**Screenshots**
```bash
[root@nixos:/mnt/etc/nixos]# nix build --out-link /tmp/tmp.Vetd1zmebx/system --store /mnt --extra-substituters auto?trusted=1 -f '<nixpkgs/nixos>' system -I nixos-config=/mnt/etc/nixos/configuration.nix
builder for '/nix/store/55p8yxb2xsbw067xd4bmxp7gc1id8dfw-osxupd10.11.5.dmg.drv' failed with exit code 1; last 7 log lines:
  
  trying https://support.apple.com/downloads/DL1877/en_US/osxupd10.11.5.dmg
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 Not Found
  error: cannot download osxupd10.11.5.dmg from any mirror
cannot build derivation '/nix/store/3xn8vykqpsl1wijindxz8677djyc2hh1-facetimehd-firmware-1.43_4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pck3j8i7xcrwggnxicfll1nx0917rhrf-firmware.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ikwca2rmcdik8j7cp7xkzd7q3dbz3i7g-nixos-system-ati-19.09.1019.c5aabb0d603.drv': 1 dependencies couldn't be built
[113 built (1 failed), 1017 copied (4784.1 MiB), 190.1 MiB DL]
error: build of '/nix/store/ikwca2rmcdik8j7cp7xkzd7q3dbz3i7g-nixos-system-ati-19.09.1019.c5aabb0d603.drv' failed
```
**Additional context**
Add any other context about the problem here.

**Metadata**
```bash
[root@nixos:/mnt/etc/nixos]# nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.81, NixOS, 19.09.1019.c5aabb0d603 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-hardware, nixos-19.09.1019.c5aabb0d603"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73368
