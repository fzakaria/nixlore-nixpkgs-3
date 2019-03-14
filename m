From: "fehrenbach" <fehrenbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell package chell fails to build
Date: Thu, 14 Mar 2019 15:15:07 +0000
Message-ID: <57642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57642
X-GitHub-Login: fehrenbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The Haskell package chell does not build due to missing dependency `patience ==0.2.*`.

I think this the culprit:
https://github.com/NixOS/nixpkgs/blob/8c0abe74f05c89fca7940edb8edbf0b4e2fa799f/pkgs/development/haskell-modules/configuration-common.nix#L1173

### Steps to reproduce
Try to get a nix-shell with purescript and nixpgks pinned to 8c0abe74f05c89fca7940edb8edbf0b4e2fa799f.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.27-1-lts, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(stefan): `"nixpkgs-19.09pre171945.b36dc66bfea"`
 - nixpkgs: `/home/stefan/.nix-defexpr/channels/nixpkgs`

(Note that this fails with a pinned nixpkg, see above.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57642
