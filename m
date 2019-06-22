From: "smithtim" <smithtim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing: remote devices lost on reboot
Date: Sat, 22 Jun 2019 17:05:56 +0000
Message-ID: <63662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63662
X-GitHub-Login: smithtim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

All remote devices that I have added to syncthing disappear when I reboot my machine.

### Steps to reproduce

Add a remote device to syncthing.  Reboot.  The remote device has disappeared from the syncthing GUI and is no longer synced.

### More information

Syncthing config is stored in `/var/lib/syncthing/config.xml`.  This file includes a list of all remote devices that have been added.  Restarting syncthing with `systemctl restart syncthing` preserves the list of remote devices, as expected.  But rebooting the machine causes them to disappear from the file.

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.19.44, NixOS, 19.09pre180443.4dd5c93998d (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre180443.4dd5c93998d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63662
