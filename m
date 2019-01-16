From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cryptsetup open --type=tcrypt no longer works (regression)
Date: Wed, 16 Jan 2019 01:35:53 +0000
Message-ID: <54019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54019
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Commit https://github.com/NixOS/nixpkgs/pull/38382 introduced `--disable-kernel_crypto` to the configuration of `cryptsetup`.

This causes `cryptsetup open --type=tcrypt` to no longer work, with the following message: `Required kernel crypto interface not available.`

### Steps to reproduce

Run `cryptsetup open --type=tcrypt ./x foo`, where `./x` is a truecrypt volume.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.79, NixOS, 18.09.1898.001b34abcb4 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1898.001b34abcb4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54019
