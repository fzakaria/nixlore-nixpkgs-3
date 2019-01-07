From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix breaking changes to make-derivation
Date: Mon, 07 Jan 2019 19:04:54 +0000
Message-ID: <51183.c452045018@nixpkgs.nixlore.dev>
In-Reply-To: <51183@nixpkgs.nixlore.dev>
References: <51183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51183#issuecomment-452045018
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit a56fe056ece1d7c0b384a08467408ded507573c7 is causing (bisected by @cleverca22, after wanting to [demonstrate cross comp in #nixos](https://logs.nix.samueldr.com/nixos/2019-01-07#1546885499-1546885500;)):

```
$ nix-instantiate -A pkgsCross.mingwW64.hello --show-trace
error: while evaluating 'optionalString' at /home/infinisil/src/nixpkgs/lib/strings.nix:180:5, called from /home/infinisil/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:185:58:
while evaluating the attribute 'cc' at /home/infinisil/src/nixpkgs/pkgs/stdenv/generic/default.nix:145:14:
while evaluating the attribute 'gcc' at /home/infinisil/src/nixpkgs/pkgs/top-level/all-packages.nix:6728:3:
while evaluating 'lowPrio' at /home/infinisil/src/nixpkgs/lib/meta.nix:52:13, called from /home/infinisil/src/nixpkgs/pkgs/top-level/all-packages.nix:6869:10:
while evaluating 'addMetaAttrs' at /home/infinisil/src/nixpkgs/lib/meta.nix:15:28, called from /home/infinisil/src/nixpkgs/lib/meta.nix:52:18:
while evaluating 'wrapCC' at /home/infinisil/src/nixpkgs/pkgs/top-level/all-packages.nix:7612:12, called from /home/infinisil/src/nixpkgs/pkgs/top-level/all-packages.nix:6869:19:
while evaluating 'wrapCCWith' at /home/infinisil/src/nixpkgs/pkgs/top-level/all-packages.nix:7591:5, called from /home/infinisil/src/nixpkgs/pkgs/top-level/all-packages.nix:7612:16:
while evaluating 'callPackageWith' at /home/infinisil/src/nixpkgs/lib/customisation.nix:108:35, called from /home/infinisil/src/nixpkgs/pkgs/top-level/all-packages.nix:7600:7:
while evaluating 'makeOverridable' at /home/infinisil/src/nixpkgs/lib/customisation.nix:67:24, called from /home/infinisil/src/nixpkgs/lib/customisation.nix:112:8:
while evaluating anonymous function at /home/infinisil/src/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:8:1, called from /home/infinisil/src/nixpkgs/lib/customisation.nix:69:12:
while evaluating the derivation attribute 'name' at /home/infinisil/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:185:11:
while evaluating 'optionalString' at /home/infinisil/src/nixpkgs/lib/strings.nix:180:5, called from /home/infinisil/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:185:58:
while evaluating the attribute 'cc' at /home/infinisil/src/nixpkgs/pkgs/stdenv/generic/default.nix:145:14:
while evaluating the attribute 'gccCrossStageStatic' at /home/infinisil/src/nixpkgs/pkgs/top-level/all-packages.nix:6793:3:
while evaluating 'wrapCCWith' at /home/infinisil/src/nixpkgs/pkgs/top-level/all-packages.nix:7591:5, called from /home/infinisil/src/nixpkgs/pkgs/top-level/all-packages.nix:6802:8:
while evaluating 'callPackageWith' at /home/infinisil/src/nixpkgs/lib/customisation.nix:108:35, called from /home/infinisil/src/nixpkgs/pkgs/top-level/all-packages.nix:7600:7:
while evaluating 'makeOverridable' at /home/infinisil/src/nixpkgs/lib/customisation.nix:67:24, called from /home/infinisil/src/nixpkgs/lib/customisation.nix:112:8:
while evaluating anonymous function at /home/infinisil/src/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:8:1, called from /home/infinisil/src/nixpkgs/lib/customisation.nix:69:12:
while evaluating the derivation attribute 'name' at /home/infinisil/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:185:11:
while evaluating the attribute 'name' at /home/infinisil/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:185:11:
while evaluating 'optionalString' at /home/infinisil/src/nixpkgs/lib/strings.nix:180:5, called from /home/infinisil/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:185:58:
while evaluating the attribute 'cc' at /home/infinisil/src/nixpkgs/pkgs/stdenv/generic/default.nix:145:14:
infinite recursion encountered, at /home/infinisil/src/nixpkgs/pkgs/stdenv/generic/default.nix:145:14
```
