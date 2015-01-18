From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Port GHCJS to Haskell NG package set
Date: Sun, 18 Jan 2015 18:55:50 +0000
Message-ID: <5828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5828
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-shell -I /home/ollie -E 'with import <nixpkgs> { }; runCommand "a" { buildInputs = haskell-ng.packages.ghcjs.ghcWithPackages (hs: with hs; []); } ""'
error: attribute ‘version’ missing, at /home/ollie/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix:4:39
(use ‘--show-trace’ to show detailed location information)
```
Does `haskell-ng` support GHCJS yet, or is that still to come?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5828
