From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdeconnect: Mounting phone's filesystem relies on `sshfs`
Date: Fri, 05 Jan 2018 00:01:31 +0000
Message-ID: <33442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33442
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

KDE connect relies on sshfs to mount a device's filesystem for browsing. This isn't a dependency of kde-connect so attempts to use this feature will mysteriously (to the end-user) fail.

Likely resolution is that sshfs should be added as propagated input

### Steps to reproduce

1. Pair a device
2. Try to browse it's filesystem
3. Get notification that `sshfs` failed to start

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.73, NixOS, 17.09.2610.d83c8080d1e (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(andrew): `"nixpkgs-18.03pre123609.93829f1b031"`
 - channels(root): `"nixos-17.09.2610.d83c8080d1e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33442
