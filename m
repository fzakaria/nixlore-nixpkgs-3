From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Taffybar should use `ghc-8.2.x`
Date: Sun, 16 Sep 2018 18:57:54 +0000
Message-ID: <46757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46757
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Taffybar (v.3.0.0) is (totally) broken when compiled with `ghc-8.4.x` due to a ghc regression that has been fixed in `ghci-8.6.x`.  See https://github.com/taffybar/taffybar/issues/358

IIUC it is going to be shipped with that version of ghc. in `nixos-18.09`.

### Steps to reproduce

Install `taffybar` using the current unstable channel in a nixos virtual machine (for instance virtualbox).
Resize the main windows a couple of time => the taffybar disappeared killed with a segfault.


## Technical details
```
λ ~ → nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.63, NixOS, 18.09pre149415.8395f9aa85e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(vagrant): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46757
