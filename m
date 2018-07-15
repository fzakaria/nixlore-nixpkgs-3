From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: binutils and gcc manpages hidden by wrappers
Date: Sun, 15 Jul 2018 00:43:48 +0000
Message-ID: <43547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43547
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `gcc` and `bin-utils` wrappers don't expose the underlying derivations' `man` outputs.

### Steps to reproduce

1. `nix run nixpkgs.binutils.man -c man ld`
2. Notice that the manpage is not found

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.14, NixOS, 18.03.132646.08d245eb31a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.12pre5788_e3013543`
 - channels(root): `"nixos-18.03.132646.08d245eb31a, nixpkgs-18.09pre142651.95a8cb3ade1"`
 - channels(ben): `"nixpkgs-18.03pre126020.931a0b8be80"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43547
