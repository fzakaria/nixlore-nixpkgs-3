From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [19.09] swapDevices.*.randomEncryption possible entropy starvation during boot
Date: Tue, 15 Oct 2019 19:21:26 +0000
Message-ID: <71204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71204
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since upgrading to 19.09, my laptop's boot process is delayed by about one minute due to entropy starvation during the boot process

**To Reproduce**
Steps to reproduce the behavior:
1. swap configuration:
 { device = "/dev/disk/by-id/yadayada-part2"; randomEncryption.enable = true; randomEncryption.source = "/dev/random"; }
2. [possibly configure other services that also need entropy during boot]
3. reboot

**Expected behavior**
A quick boot as in 19.03 with max 1 second used by the swap initalization.

**Screenshots**
$ systemd-analyze plot | fgrep mkswap
  <text class="left" x="1018.920" y="694.000">mkswap-dev-disk-byx2did-nvmex2dSamsung_SSD_970_EVO_2TB_S464NB0M401994Dx2dpart2.service (1min 723ms)</text>

**Additional context**
This is on physical hardware, not on VM. Replacing random with urandom leads to instant boot, but has the obvious problem with the missing entropy.

**Metadata**
# nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.79, NixOS, 19.09.830.496bdc7e334 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.830.496bdc7e334"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
swapDevices.*.randomEncryption
# a list of nixos modules affected by the problem
module: nixos/modules/config/swap.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71204
