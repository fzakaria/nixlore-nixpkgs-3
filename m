From: "mfossen" <mfossen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux_testing_bcachefs broken on commits earlier than 8/21
Date: Thu, 30 Aug 2018 01:21:59 +0000
Message-ID: <45769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45769
X-GitHub-Login: mfossen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Older bcachefs kernels were writing invalid dirents which were broken on newer kernels up until recently when the following commit fixed the issue:

https://evilpiepirate.org/git/bcachefs.git/commit/?id=446219cb11af8b6a4c6b837e336bac45f43854c9

### Steps to reproduce

Create a bcachefs filesystem on the older Nixos version from the following link: https://github.com/NixOS/nixpkgs/commit/d043a30d62ad60bc7a1eb3d0f750a5b9c2d98936

Upgrade to more recent one, attempt to mount and use the filesystem. Get tons of errors and broken fsck attempts.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0, NixOS, 18.03.133174.edd63e05d1e (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03"`
 - channels(mitch): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45769
