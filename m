From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell packages lose theire "overrideScope" attribute after a normal "override"
Date: Fri, 14 Aug 2015 21:23:31 +0000
Message-ID: <7953.c131241942@nixpkgs.nixlore.dev>
In-Reply-To: <7953@nixpkgs.nixlore.dev>
References: <7953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7953#issuecomment-131241942
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti What's the solution to this problem?  I'm trying to build a command-line script for building a given project with profiling enabled.  This fails due to the same problem:
``` bash
    nix-build "$@" -E 'let pkgs = import <nixpkgs> {}; in (pkgs.stdenv.lib.callPackageWith
      (pkgs // pkgs.haskell7102Packages) ./default.nix {}).overrideScope (self: super:
      {inherit (pkgs) stdenv; mkDerivation = drv: super.mkDerivation (drv //
      { enableLibraryProfiling = true; });})'
```
