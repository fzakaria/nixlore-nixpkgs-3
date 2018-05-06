From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine: WINEARCH set to win64 but '/tmp/prefix' is a 32-bit installation
Date: Sun, 06 May 2018 05:57:57 +0000
Message-ID: <40023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40023
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I want to create 64-bit prefix, but this doesn't work. Looking at the `wineboot` script, there is no `wine64` it calls in the package, so it calls `wine` instead and creates 32-bit prefix.

### Steps to reproduce

```sh
WINEPREFIX="/tmp/prefix" WINEARCH=win64 wineboot
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.38, NixOS, 18.09pre138871.af55a0c3002 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40023
