From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: attribute 'linuxPackages_testing_bcachefs' missing
Date: Mon, 09 Jul 2018 14:33:03 +0000
Message-ID: <43253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43253
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Attempting to use `boot.supportedFilesystems = [ "bcachefs" ];` leads to

`error: attribute 'linuxPackages_testing_bcachefs' missing`

I strongly suspect that 298e170b36b79f4c6b19816a7abbf8392a490840 is to blame. What the?

@NeQuissimus, @vcunat, @samueldr

### Steps to reproduce

`boot.supportedFilesystems = [ "bcachefs" ];`

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0, NixOS, 18.03.132821.56fad146a12 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1pre6148_a4aac7f`
 - channels(root): `"nixos-18.03, nixos-hardware, home-manager"`
 - channels(monk): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43253
