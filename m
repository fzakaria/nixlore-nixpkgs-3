From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: For Kernel 5.3 "nixos-rebuild switch" failing with no support for zfsonlinux
Date: Sat, 21 Sep 2019 05:04:44 +0000
Message-ID: <69187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69187
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After system NixOs was updated to latest Linux Kernel 5.3 can run anymore update on the system

```sh
nixos-rebuild switch --upgrade
unpacking channels...
building Nix...
building the system configuration...
error: Linux v5.3 is not yet supported by zfsonlinux v0.8.1.
Try zfsUnstable or set the NixOS option boot.zfs.enableUnstable.

(use '--show-trace' to show detailed location information)
```
Note: I am not using zfs or have any configuration referring to zfs
Note 2: System is on the unstable channel

**To Reproduce**
Steps to reproduce the behavior:
1. in configuration.nix
boot.kernelPackages = pkgs.linuxPackages_latest;
2. After kernel update run 
nixos-rebuild switch --upgrade

**Expected behavior**
Update system with latest packages or update with changes done in a configuration files

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```sh
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0, NixOS, 20.03pre193701.262b328b0ba (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-20.03pre193781.d484f2b7fc0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69187
