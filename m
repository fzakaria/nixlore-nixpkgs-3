From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting unFree for overriden, pinned packages
Date: Tue, 13 Sep 2016 19:41:04 +0000
Message-ID: <18527.c246799538@nixpkgs.nixlore.dev>
In-Reply-To: <18527@nixpkgs.nixlore.dev>
References: <18527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18527#issuecomment-246799538
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rasendubi, you may find my configuration @ https://git.joko.gr/joko/etc-nixos

Basically, just put `nixpkgs.config.packageOverrides = import ./pkgs.nix;` in your configuration.nix and then the contents I've pasted to a file named `pkgs.nix` and placed in the same directory.

@abbradar, to use your snippet I've changed my `pkgs.nix` accordingly:

```
{ config, pkgs, ... }:

let
  inherit (pkgs) callPackage;
  fetchNixPkgs = { rev, sha256 }:
  pkgs.fetchFromGitHub {
    inherit sha256 rev;
    owner = "jokogr";
    repo = "nixpkgs";
  };
  pinnedPkgs = import (fetchNixPkgs {
    rev = "b4e2b6bc6aac50094dad02a01d34d0aaca7eb3f4";
    sha256 = "03c54sfnkrcp833wd9xq98lf5f4rq32mibpzlc1chypj52kmvgy8";
  }) { inherit config; };
in {
  inherit (pinnedPkgs) texlive idea;
}
```

This created some load on my machine and after a while it still failed:

```
% sudo nixos-rebuild switch
building Nix...
building the system configuration...
Too many heap sections: Increase MAXHINCR or MAX_HEAP_SECTS
nix-instantiate killed by signal 6
```

I think by inheriting config, it goes into a never-ending loop of overriding packages.
