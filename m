From: "giacomocariello" <giacomocariello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: s3ql missing dependencies
Date: Wed, 22 Jan 2020 14:07:51 +0000
Message-ID: <78288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78288
X-GitHub-Login: giacomocariello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

s3ql's umount.s3ql command requires util-linux's umount and psmisc's fuser. This can be checked in s3ql/umount.py, function blocking_umount(mountpoint) (line 115).

### Steps to reproduce

if umount is not in path, umount.s3ql /mountpoint returns:

FileNotFoundError: [Errno 2] No such file or directory: 'umount': 'umount'

if fuser is not in path, umount.s3ql /mountpoint returns:

FileNotFoundError: [Errno 2] No such file or directory: 'fuser': 'fuser'

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.13, NixOS, 19.09.1914.d14cea0dec2 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.1914.d14cea0dec2, nixos-unstable-20.03pre209840.a65f338ccbd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78288
