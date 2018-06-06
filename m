From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libstdc++5 broken on master
Date: Wed, 06 Jun 2018 14:09:01 +0000
Message-ID: <41585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41585
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`libstdc++5` [fails to build on master](https://hydra.nixos.org/build/75465328), preventing `skypeforlinux` from being built.

Note: It appears `skypeforlinux` builds and runs fine without `libstdc++5`. Should it be removed as a dependancy?

### Steps to reproduce

`nix run nixpkgs.libstdcxx5`

## Technical details

 - host os: `Linux 4.17.0, NixOS, 18.09pre142200.f44c16401e7 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos, nixos-stable-18.03-small, nixos-unstable"`
 - channels(tk): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41585
