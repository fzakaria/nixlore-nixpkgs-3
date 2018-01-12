From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stage-1-init.sh: bcachefs and fsck
Date: Fri, 12 Jan 2018 06:28:29 +0000
Message-ID: <33772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33772
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Bcachefs fsck is working fine when run from the terminal. `$ bcachefs fsck /dev/sda1`
I assume bcachefs is not implemented in the fsck program itself, so perhaps having a special-case scenario for bcachefs in stage-1-init.sh until fsck implements it would be ideal, since the bcachefs program does implement a filesystem check?

### Steps to reproduce
Boot with bcachefs filesystem.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.11.0, NixOS, 18.03pre125026.f607771d0f5 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre125026.f607771d0f5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33772
