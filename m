From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry pi 3: change governor and dynamic cpu frequence scaling
Date: Fri, 13 Jul 2018 01:11:05 +0000
Message-ID: <43450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43450
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't find any way to have a dynamic cpu frequence scaling on the raspberry pi 3 B+.

### Steps to reproduce

- Install nixos using the image https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-399715748
- Change`/boot/config.txt` into:
```
kernel=u-boot-rpi3.bin
arm_control=0x200
avoid_warnings=1
force_turbo=0
enable_uart=0
```
- Add in `/etc/nixos/configuration.nix` a line `powerManagement.cpuFreqGovernor = "ondemand";`
- Run `watch vcgencmd measure_clock arm` to watch the frequence
- Install `stress` and run `stress --cpu 4 --timeout 60` to stress the cpu

The frequence never change.

NB: Note that the folder `/sys/devices/system/cpu/cpu0/cpufreq` does not exist.

## Technical details
```
 - system: `"aarch64-linux"`
 - host os: `Linux 4.18.0-rc1, NixOS, 18.09.git.fc4ab42 (Jellyfish)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09.git.fc4ab42"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43450
