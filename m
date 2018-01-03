From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: More specific dependencies for arbtt are needed
Date: Wed, 03 Jan 2018 14:53:38 +0000
Message-ID: <33375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33375
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, the handy time tracker `arbtt` fails to build. This is because it requires that the Haskell package `X11` was built with the `libXScrnSaver` system library, which is an optional dependency of the `X11` package. `arbtt` itself doesn't require `libXScrnSaver`.

I'll gladly prepare a pull request to solve this issue, however I don't know the correct starting point. I can easily fix the problem locally by adding `libXScrnSaver` to the `compiledWithXScreenSaver` section of the `X11` package in `pkgs/development/haskell-modules/hackage-packages.nix`, but this file is auto-generated and therefore shouldn't be touched. Any pointers to the correct solution will be greatly appreciated and will hopefully result in a pull request solving this issue. :-)

### Steps to reproduce

Try to build `arbtt` using `nix-shell -p haskellPackages.arbtt`. Depending on when you try to reproduce, you might run into a unrelated problem pertaining a dependency problem with `bytestring-progress` and `time`. This unrelated problem is already being fixed (#33373).

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.7, NixOS, 18.03pre124015.f59a0f7f1a6 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre124015.f59a0f7f1a6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33375
