From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.zfs.autoScrub.enable renders system unbootable
Date: Mon, 07 Jan 2019 17:48:47 +0000
Message-ID: <53583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53583
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

System hangs during boot when the timer configured via `services.zfs.autoScrub.enable` fires during the boot sequence.

### Steps to reproduce

1. Enable `services.zfs.autoScrub.enable` option.
2. Configure `services.zfs.autoScrub.interval` option such that the timer will be due to run immediately upon the next reboot of the system.
3. `nixos-rebuild boot`
4. Shutdown; allow sufficient amount of time to pass. Boot the system, observe the system to hang during the boot sequence.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.13, NixOS, 19.03.git.d1fff1e (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(pbogdan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53583
