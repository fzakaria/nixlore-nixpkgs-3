From: "Aver1y" <Aver1y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] haskell: Fix developPackage ignoring extend
Date: Mon, 25 May 2020 01:22:41 +0000
Message-ID: <88841.c633333050@nixpkgs.nixlore.dev>
In-Reply-To: <88841@nixpkgs.nixlore.dev>
References: <88841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88841#issuecomment-633333050
X-GitHub-Login: Aver1y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is an example:

**default.nix**
```nix
{ pkgs ? import <nixpkgs> {} }:

(pkgs.haskellPackages.extend (self: super: {
  base-with-a-strange-name = self.base;
})).developPackage {
  root = ./.;
}
```
**example.cabal**
```cabal
name:                example
version:             0.1.0.0

library
  build-depends:       base-with-a-strange-name
```
**Before patch**
```
$ nix-build
error: anonymous function at [...] called without required argument 'base-with-a-strange-name', at [...]
```
**After**
```
$ nix-build --arg pkgs "import ../nixpkgs {}"
 derivations will be built:
  /nix/store/apdqihqw89l1z2d2sxcr02q0wz6dfjkx-example-0.1.0.0.drv
building '/nix/store/apdqihqw89l1z2d2sxcr02q0wz6dfjkx-example-0.1.0.0.drv'...
[...]
```
