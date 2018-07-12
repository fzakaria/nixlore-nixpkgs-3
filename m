From: "cumber" <cumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsPackagesNg.overrideScope throws error: attribute 'fixed-points' missing
Date: Thu, 12 Jul 2018 01:59:16 +0000
Message-ID: <43398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43398
X-GitHub-Login: cumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After updating to the latest nixos-unstable, my standard package set no longer evaluates. I tracked it down to my use of an override to an emacs package via overlay using `emacsPackagesNg.overrideScope`.

### Steps to reproduce

I can reproduce this without the specifics of my overlays, simply by calling `emacsPackagesNg.overrideScope`:
```
% NIX_PATH="nixpkgs-overlays=/var/empty:$NIX_PATH" nix repl
Welcome to Nix version 2.0.4. Type :? for help.

nix-repl> :l <nixpkgs>
Added 9157 variables.

nix-repl> emacsPackagesNg.overrideScope (super: self: {})
error: attribute 'fixed-points' missing, at /nix/store/ibgff69gncb7lf3cpi6180lzlsxn5lgw-nixos-18.09pre145679.dae9cf6106d/nixos/lib/customisation.nix:205:14
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.53, NixOS, 18.09pre145679.dae9cf6106d (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre145679.dae9cf6106d"`
 - channels(cumber): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43398
