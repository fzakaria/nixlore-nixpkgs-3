From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell developPackage error: creating directory '/nix/var
Date: Fri, 31 Aug 2018 08:39:13 +0000
Message-ID: <45775.c417595285@nixpkgs.nixlore.dev>
In-Reply-To: <45775@nixpkgs.nixlore.dev>
References: <45775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45775#issuecomment-417595285
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this with
```
{ pkgs ? import <nixpkgs> {} }:

pkgs.haskellPackages.developPackage {
  root = ./emptydir; # this directory does not contain an emptydir.cabal
}
```
Note that your hs.cabal is a symlink to a file in /home/teto.
