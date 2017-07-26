From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error using ghc821 in nix shell
Date: Wed, 26 Jul 2017 04:33:32 +0000
Message-ID: <27652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27652
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I try to use the ghc821 compiler in a nix shell with nixpkgs master ( cadb42f ) it does not successfully make a shell. 

### Steps to reproduce

```
nix-shell -I ~/p/nixpkgs -p haskell.packages.ghc821.ghc --show-trace

error: while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘shell’ at /nix/store/3ldh2mcz8c9vq1g14xvyxr2f2ldyqp4g-nixos-17.09pre105622.f0fac3b578/nixos/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating ‘getOutput’ at /nix/store/3ldh2mcz8c9vq1g14xvyxr2f2ldyqp4g-nixos-17.09pre105622.f0fac3b578/nixos/lib/attrsets.nix:453:23, called from undefined position:
while evaluating ‘getCrossDrv’ at /nix/store/3ldh2mcz8c9vq1g14xvyxr2f2ldyqp4g-nixos-17.09pre105622.f0fac3b578/nixos/pkgs/stdenv/generic/default.nix:133:21, called from undefined position:
while evaluating the attribute ‘packages.ghc821.ghc’ at /nix/store/3ldh2mcz8c9vq1g14xvyxr2f2ldyqp4g-nixos-17.09pre105622.f0fac3b578/nixos/pkgs/top-level/haskell-packages.nix:111:3:
attribute ‘ghc821’ missing, at (string):1:66
```

tagging @shlevy @k0001

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27652
