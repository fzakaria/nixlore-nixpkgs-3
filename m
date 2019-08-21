From: "taojang" <taojang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda doesn't build in master
Date: Wed, 21 Aug 2019 20:55:44 +0000
Message-ID: <57746.c523645501@nixpkgs.nixlore.dev>
In-Reply-To: <57746@nixpkgs.nixlore.dev>
References: <57746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57746#issuecomment-523645501
X-GitHub-Login: taojang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are still issues with above method, I ended up with this:

```
> cat .config/nixpkgs/overlays/agda.nix                                                ~
let
  nixpkgs = builtins.fetchTarball rec {
    url = "https://github.com/NIXOS/nixpkgs/archive/c89b2de425db938a06a418a11f792ca1ab7ea9ff.tar.gz";
    sha256 = "1qmbxh0b84pgj9qxs4ajqp534mb8dw263pkl8cmhyxq1fvvzr0dn";
  };

  pkgs = import nixpkgs {};
  nixexpr = pkgs.fetchgit {
    url = "https://github.com/srdqty/nix-agda-with-packages";
    rev = "f109205c74490f7e5308d39c3beab8ba86253eab";
    sha256 = "1fsjxy7i2l7px43hgz1vyzbqmvlgclajiirp0fgpi2wzv6m3vzha";
  };
  nix-agda = import nixexpr {
    Agda = pkgs.haskellPackages.Agda;
    fetchgit = pkgs.fetchgit;
    ghcWithPackages = pkgs.haskellPackages.ghcWithPackages;
    glibcLocales = pkgs.glibcLocales;
    makeWrapper = pkgs.makeWrapper;
    stdenv = pkgs.stdenv;
    symlinkJoin = pkgs.symlinkJoin;
  };
  agdaPackages = [nix-agda.agdaPackages.agda-stdlib];
in

self: super:
{
  agda-env = (nix-agda.agdaWithPackages (pkgs: with pkgs; agdaPackages)).overrideAttrs(old: {
    name = "agda-env";
  });
}
```
