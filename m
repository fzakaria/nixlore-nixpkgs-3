From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE will not automatically update it's start menu
Date: Tue, 22 May 2018 10:14:34 +0000
Message-ID: <40915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40915
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
KDE does not automatically run `kbuildsycoca5`, thus leading to broken links to software that NixOS is in fact correctly linking in `/run/current-system/sw/share/applications`

### Steps to reproduce
Install KDE Plasma 5.
Use it for a little while.
Notice sometimes stuff like the `steam` desktop file will not update, or after a `nixos-rebuild switch` the start menu will not display new packages, either until a logout, a restart, or running `kbuildsycoca5` in the terminal.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.41, NixOS, 18.03.132405.ee80654b526 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03, nixos-unstable, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40915
