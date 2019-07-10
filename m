From: "augu5te" <augu5te@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Implicit behavior of nixos-install --no-root-password is unexpected
Date: Wed, 10 Jul 2019 12:56:33 +0000
Message-ID: <64569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64569
X-GitHub-Login: augu5te
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The resulting differences between nixos-install --no-root-password and nixos-install are error prone.

In the case of the use of --no-root-password  the root directory contains only etc and nix directories, without it the root directory is totally populated.

IMHO, the natural expected behavior is to have the same root directory settlement with and without  --no-root-password option.

The complete root directory settlement seems triggered by nixos-enter but is not called  with --no-root-password option

### Steps to reproduce
Tests conducted with Minimal 19.03 installation CD, qemu and attached virtual disk

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64569
