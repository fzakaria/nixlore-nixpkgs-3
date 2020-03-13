From: "ertw" <ertw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Fri, 13 Mar 2020 01:02:43 +0000
Message-ID: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455
X-GitHub-Login: ertw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Following the ARM guide in the wiki, I attempted to boot using `boot.kernelPackages = pkgs.linuxPackages_latest;` After fiddling around with my config for a while, I eventually discovered that I could get it to boot with `boot.kernelPackages = pkgs.linuxPackages_4_19;`

Using 5.4.23, I'm able to select which generation to boot into, but selecting one with 5.4.23 never gets past `Starting kernel ...`

I'm able to press ctrl-alt-delete at that stage to reboot and successfully boot into a generation with 4.19.107. 

**To Reproduce**
Steps to reproduce the behavior:
1. Follow the wiki guide, and copy the recommended default config for Raspberry Pi 3
1. Run `nixos-rebuild switch` and reboot

**Expected behavior**
Boot into latest kernel

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"aarch64-linux"`
 - host os: `Linux 4.19.107, NixOS, 19.09.2201.7d31bbceaa1 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-unstable-20.09pre215947.82b54d49066, nixos-19.09.2201.7d31bbceaa1"`
 - channels(ertw): `"nixpkgs-unstable-20.09pre215991.93ba4ecd586"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/82455
