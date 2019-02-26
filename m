From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Collision between btrfs-progs and dosfstools, prevents nixos-rebuild
Date: Tue, 26 Feb 2019 21:28:16 +0000
Message-ID: <56432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56432
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixos-rebuild switch` fails with:

```
building '/nix/store/1hj0as7nxvp8ygi2g64p9cyd0wypggbh-system-fish-completions.drv'...
collision between `/nix/store/8pjk8dan7n882bdabz0fz5lgir7xqhri-btrfs-progs-4.20.1-fish-completions/mkfs.fish' and `/nix/store/fjqabfg5nwj3313c828ikvhm443n6iay-dosfstools-4.1-fish-completions/mkfs.fish'
builder for '/nix/store/1hj0as7nxvp8ygi2g64p9cyd0wypggbh-system-fish-completions.drv' failed with exit code 25
cannot build derivation '/nix/store/2qr8mqnjws0gw3y37zn9zy1nndd5zgsv-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h6mn1vkyy1b1182mvwnybmfhnpn1dprc-nixos-system-meta-19.09pre170705.1233c8d9e9b.drv': 1 dependencies couldn't be built
error: build of '/nix/store/h6mn1vkyy1b1182mvwnybmfhnpn1dprc-nixos-system-meta-19.09pre170705.1233c8d9e9b.drv' failed
```


### Steps to reproduce

With fish, btrfs-progs, and dosfstools all installed:

1. nix-channel --update
2. nixos-rebuild switch

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.11, NixOS, 19.03pre170287.19eedaf867d (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre170705.1233c8d9e9b"`
 - channels(dan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56432
