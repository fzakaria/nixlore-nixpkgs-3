From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error using ghc821 in nix shell
Date: Wed, 26 Jul 2017 22:55:03 +0000
Message-ID: <27652.c318206523@nixpkgs.nixlore.dev>
In-Reply-To: <27652@nixpkgs.nixlore.dev>
References: <27652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27652#issuecomment-318206523
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying it on a NixOS machine before. Here it is on my ubuntu-1604 machine, trying @Ericson2314's suggestions:
```
ryantm@ryantm-1604 ~/p/nixpkgs (master)$ git log -1
commit d82fa7f915cfaa5300763208ac7b4d39afa6f347
Author: Cray Elliott <MP2E@archlinux.us>
Date:   Wed Jul 26 15:36:49 2017 -0700

    wineUnstable: 2.12 -> 2.13
ryantm@ryantm-1604 ~/p/nixpkgs (master)$ nix-shell -I . -p haskell.packages.ghc812.ghc --show-trace
error: while evaluating the attribute ‘buildInputs’ of the derivation ‘shell’ at /nix/store/6w9826g176ja0jkp4q1g03xwyr3qnlw4-nixpkgs-17.09pre108299.ec9a23332f/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating ‘getOutput’ at /nix/store/6w9826g176ja0jkp4q1g03xwyr3qnlw4-nixpkgs-17.09pre108299.ec9a23332f/nixpkgs/lib/attrsets.nix:450:23, called from undefined position:
while evaluating ‘getCrossDrv’ at /nix/store/6w9826g176ja0jkp4q1g03xwyr3qnlw4-nixpkgs-17.09pre108299.ec9a23332f/nixpkgs/pkgs/stdenv/generic/default.nix:151:21, called from undefined position:
while evaluating the attribute ‘packages.ghc812.ghc’ at /nix/store/6w9826g176ja0jkp4q1g03xwyr3qnlw4-nixpkgs-17.09pre108299.ec9a23332f/nixpkgs/pkgs/top-level/haskell-packages.nix:111:3:
attribute ‘ghc812’ missing, at (string):1:66
ryantm@ryantm-1604 ~/p/nixpkgs (master)$ nix-shell -I "nixpkgs=/home/ryantm/p/nixpkgs" -p haskell.packages.ghc812.ghc --show-trace
error: while evaluating the attribute ‘buildInputs’ of the derivation ‘shell’ at /home/ryantm/p/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating ‘getOutput’ at /home/ryantm/p/nixpkgs/lib/attrsets.nix:450:23, called from undefined position:
while evaluating anonymous function at /home/ryantm/p/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:38:15, called from undefined position:
while evaluating the attribute ‘packages.ghc812.ghc’ at /home/ryantm/p/nixpkgs/pkgs/top-level/haskell-packages.nix:118:3:
attribute ‘ghc812’ missing, at (string):1:66
ryantm@ryantm-1604 ~/p/nixpkgs (master)$ nix-env --version
nix-env (Nix) 1.11.10
```
