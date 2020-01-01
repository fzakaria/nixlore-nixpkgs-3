From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry Pi Image building hangs on `cptofs`
Date: Wed, 01 Jan 2020 12:36:30 +0000
Message-ID: <76780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76780
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I try to produce an SD image for AArch64 with WiFi & SSH, I use the `nixpkgs/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix`, it hangs forever at the ext4 image creation part, especially on `cptofs`.

I should mention I'm not on AArch64, so I use `qemu-aarch64-static`.
I see it's being used also for `cptofs` (unsure if it's right).

I have a fairly decent CPU: `Intel(R) Core(TM) i7-8550U CPU @ 1.80GHz`.

It has been running for more than 11 hours according to htop. I tried to strace/gdb attach to the process, and it seems like stuck in a very long syscall with 100 % of CPU consumption.

Also, I'm using Arch Linux with Nix daemon to perform those builds, I added the extra-platform stuff.

**To Reproduce**
Steps to reproduce the behavior:
1. Try to create a SD card image under non-NixOS, non-AArch64 machine.
2. See if it completes.

**Expected behavior**
It should take a reasonable amount of time.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.91-1-lts, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixpkgs-20.03pre200828.1e7ddf233a5"`
 - channels(raito): `"nixpkgs-20.03pre206786.62ef779f2a5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: nixpkgs/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76780
