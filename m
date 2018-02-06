From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hledger on darwin: fails to build because stdenv.system == darwin but ghc calls it osx
Date: Tue, 06 Feb 2018 01:19:33 +0000
Message-ID: <34644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34644
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

hledger fails to build on darwin

### Steps to reproduce

`nix-build '<nixpkgs>' -A hledger`

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(clacke): `"nixpkgs-18.03pre126798.42b9b8f7c86"`

The commit that introduced the error was `b7e6ac151592bd3c7595e60e9ecf9e1e3c013fe9` `hledger: install man pages and info files`.

The install code assumes the man pages will be there and that `mkdir -p $out/share/man` will be run, so the *.info install only does `mkdir $out/share/info` and fails. The root problem is that it looks for man and info files in `$data/share/${self.ghc.name}/${pkgs.stdenv.system}-${self.ghc.name}`. On linux this works, but on darwin `pkgs.stdenv.system` is `darwin`, whereas ghc calls the system `osx` in the directory name.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34644
