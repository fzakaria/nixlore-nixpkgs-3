From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.hfsevents fails to build on darwin
Date: Thu, 21 Mar 2019 10:31:20 +0000
Message-ID: <58028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58028
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
error: Package ‘hfsevents-0.1.6’ in /nix/store/i9q775988fzd4iz6p62b6i9p8ygcqrmf-source/pkgs/development/haskell-modules/hackage-packages.nix:111221 is not supported on ‘x86_64-apple-darwin’, refusing to evaluate.
```

The issue is due to an inverted logic error marking `hfsevents` not supported on darwin when it should be marked as only supported darwin instead.

https://github.com/NixOS/nixpkgs/blob/4708d3f84bce8c6bec0d989df1b33c59beb97821/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L2477

https://github.com/NixOS/nixpkgs/commit/7a67c9da33ebdf158a8291bbed09120f4dd7e29f#diff-d9687f7c9d1aceca689b0868d33211eeR2531

cc @peti

### Steps to reproduce

`nix-build` an expression depending on `hfsevents`

## Technical details

Nix 2.0.4 on x86_64-darwin on Travis

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58028
