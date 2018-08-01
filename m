From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs tarball: using ag alias breaks eval-release.nix check
Date: Wed, 01 Aug 2018 08:57:42 +0000
Message-ID: <44299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44299
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Merging #44273 broke the nixpkgs tarball with [this error](https://hydra.nixos.org/build/78901153/nixlog/1)  in `eval-release.nix`, apparently because the alias `ag` for `silver-searcher` is not known in that context.

Bug or feature? If this behavior is intended, does it mean that aliases cannot be used in derivations?

### Steps to reproduce

`nix-build pkgs/top-level/release.nix -A tarball` on  master 696b42696327f1d8a900e9c58259476f2ad1d5a4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44299
