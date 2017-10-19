From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't override haskellPackages.binary
Date: Thu, 19 Oct 2017 17:21:01 +0000
Message-ID: <30355.c337977411@nixpkgs.nixlore.dev>
In-Reply-To: <30355@nixpkgs.nixlore.dev>
References: <30355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30355#issuecomment-337977411
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The trick is to use `haskell.lib.dontCheck`:
```nix
let
  pkgs = import <nixpkgs> {};
  lib = pkgs.haskell.lib;
in (pkgs.haskellPackages.override {
  overrides = self: super: {
    binary = lib.dontCheck super.binary_0_8_5_1;
  };
}).binary
```
works without any issues :smile:.
