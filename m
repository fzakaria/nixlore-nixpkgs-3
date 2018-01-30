From: "pjan" <pjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adds modifier option to developPackage
Date: Tue, 30 Jan 2018 11:07:17 +0000
Message-ID: <34405.c361560274@nixpkgs.nixlore.dev>
In-Reply-To: <34405@nixpkgs.nixlore.dev>
References: <34405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34405#issuecomment-361560274
X-GitHub-Login: pjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example of how to use it (`default.nix` in the root of a haskell repo):
```nix
{ pkgs ? import <nixpkgs> {} }:
  pkgs.haskellPackages.developPackage {
    root = ./.;
    modifier = pkgs.haskell.lib.doBenchmark;
  }
```
without it, enabling Benchmarks (example given here, but all the modifiers in `pkgs.haskell.lib` qualify) can't be done using the `developPackage` abstraction (at least not to my knowledge, so if it's possible to do it differently, I'm happy to learn how)
