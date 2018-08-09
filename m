From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grep for "serious configure-time warning" in Haskell generic builder is not precise enough
Date: Thu, 09 Aug 2018 09:06:28 +0000
Message-ID: <44812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44812
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The simple grep in the Haskell generic builder returns a false positive if you pass `-v3` as a configure flag. `-v3` prints all env vars, one of which obviously mentions the precise term that the grep searches for.

I think it would be sufficient to make the grep only match from the start of a line?

https://github.com/NixOS/nixpkgs/blob/4fbae5c3011e67964c08431424c44c17a4c8115c/pkgs/development/haskell-modules/generic-builder.nix#L344

### Steps to reproduce
```
let
  nixpkgs = import <nixpkgs> {};
  v3 = drv: nixpkgs.haskell.lib.appendConfigureFlag drv "-v3";
in
  v3 nixpkgs.haskellPackages.groups
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44812
