From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: support musl-native!
Date: Fri, 13 Jul 2018 17:19:46 +0000
Message-ID: <43369.c404897876@nixpkgs.nixlore.dev>
In-Reply-To: <43369@nixpkgs.nixlore.dev>
References: <43369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43369#issuecomment-404897876
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @nh2 as this is very relevant for https://github.com/nh2/static-haskell-nix (and anyone interested in using haskell w/musl).

@dtzWill I don't quite get how I'm supposed to use it.

If I change https://github.com/nh2/static-haskell-nix/blob/9f5351aefda0ddc3c1e8482b4acfbb8077323485/default.nix#L1

to
```
{ nixpkgs ? import <nixpkgs> { crossSystem = { config = "x86_64-unknown-linux-musl"; }; }, compiler ? "ghc821Binary" }:
```
and build I get
```
% NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/2c07921cff84dfb0b9e0f6c2d10ee2bfee6a85ac.tar.gz nix-build --no-out-link
error: assertion failed at /nix/store/w1fndb8swaamrf7amgjjvxfp12nifl2d-2c07921cff84dfb0b9e0f6c2d10ee2bfee6a85ac.tar.gz/pkgs/development/compilers/ghc/8.2.1-binary.nix:7:1
```
That is the assertion https://github.com/dtzWill/nixpkgs/blob/e065779af185b07566b9bbc4d2fc2ea70fdf3856/pkgs/development/compilers/ghc/8.2.1-binary.nix#L6-L7
