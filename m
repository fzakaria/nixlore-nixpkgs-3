From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] gcc: put target-specific libs in lib output
Date: Sun, 05 May 2019 00:22:25 +0000
Message-ID: <58606.c489375790@nixpkgs.nixlore.dev>
In-Reply-To: <58606@nixpkgs.nixlore.dev>
References: <58606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58606#issuecomment-489375790
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

already talked on IRC with @matthewbauer a bit about this but I'm having trouble testing the other gcc versions to complete this PR (and building u-boot for the odroid-c1). Specifically I'm having trouble cross compiling with a different version of the gcc toolchain, I have tried:
```
nix-build -E 'with (import <nixpkgs> {}).pkgsCross.armv7l-hf-multiplatform; hello.override { stdenv = overrideCC stdenv gcc48; }'
```
which resulted in this log https://pastebin.com/3zhaiuKL

trying:
```
nix-build -E 'with (import <nixpkgs> {}).pkgsCross.armv7l-hf-multiplatform; hello.override { stdenv = overrideCC stdenv buildPackages.gcc48; }'
```
runs without error, but a `nix-store -qR result | grep gcc` reveals its linked to the wrong gcc.

how should I do this?
