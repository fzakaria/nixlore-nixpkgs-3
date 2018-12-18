From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ttyrec: open(fd, O_RDWR): Bad address
Date: Tue, 18 Dec 2018 16:41:56 +0000
Message-ID: <52491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52491
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
$ ttyrec 
open(fd, O_RDWR): Bad address
```

This problem was also mentioned earlier in https://github.com/NixOS/nixpkgs/issues/18460#issuecomment-245900775.

### Steps to reproduce

1. `nix run nixpkgs.ttyrec`
2. `ttyrec`

It's the same when you install it.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.87, NixOS, 18.09.1651.4f3446f2991 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1651.4f3446f2991, nixos-hardware, nixos-unstable-19.03pre162468.ad3e9191d16"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52491
