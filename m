From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using Cabal packages from source
Date: Sat, 29 Oct 2016 03:16:19 +0000
Message-ID: <19958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19958
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's really handy to, at times, just pull down a cabal package from github or some other source and use it for a derivation. I wasn't able to find anything for this so I created a little helper for myself. Is this already available somewhere? If not, can we add this to a sensible spot?

``` nix
{ runCommand, fetchzip, cabal2nix }:
let
  package-src = runCommand "package-src" {
    src = fetchzip {
      url = "....zip";
      sha256 = "...";
    };
    buildInputs = [ cabal2nix ];
  }
  ''
    mkdir -p $out
    cp -r $src/* $out
    cd $out
    cabal2nix . > package.nix
  '';
in pkgs.haskellPackages.callPackage "${package-src}/package.nix" {}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19958
