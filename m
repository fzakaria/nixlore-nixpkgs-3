From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pillow fails to build on non-nixos system
Date: Mon, 05 Mar 2018 01:12:57 +0000
Message-ID: <36317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36317
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried to build `python{2,3}Packages.pillow` on ArchLinux and it [failed](https://gist.github.com/timokau/22d9933b38a5bf1cf3381a8f0e593737) because of some problem with `libjpeg`.

The same build works under nixos.

### Steps to reproduce

Try to build `pillow` (either python version) on a non-nixos machine. Not sure if this is reliably reproducable.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.23-1-lts, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixpkgs-18.03pre129189.c2fbd472a4e"`
 - channels(timo): `"nixpkgs-18.03pre129189.c2fbd472a4e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

The build was from nixpkgs checkout 76a01ad9d.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36317
