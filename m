From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.ghc-mod is broken
Date: Mon, 12 Nov 2018 04:25:08 +0000
Message-ID: <36604.c437750378@nixpkgs.nixlore.dev>
In-Reply-To: <36604@nixpkgs.nixlore.dev>
References: <36604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36604#issuecomment-437750378
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use this [hack](https://github.com/wizzup/hie-nix/commit/279a9bb8baad82ea20f18056420b58ce763ee4ad) and this expression to *steal* `hie's ghc-mod`.
```
# hie_ghc-mod.nix
{ pkgs ? import <nixpkgs> {} }:
with pkgs;

let
  hie-nix = fetchFromGitHub {
      owner = "wizzup";
      repo = "hie-nix";
      rev = "279a9bb8baad82ea20f18056420b58ce763ee4ad";
      sha256 = "1j6763lzgif3wrz28gjsqp201r75rlf7gc3sjhcfa1ix74z0a6ds";
    };

  ghc-mod84 = (import hie-nix { }).ghc-mod84;
in
  mkShell {
    name = "haskell-sh";
    buildInputs = [ ghc-mod84 hlint ghc ];

    shellHook = ''
      eval "$(egrep ^export "$(type -p ghc)")"
      export PS1=$'\[\033[1;32m\][$name\u2234\W]\n$ \[\033[0m\]'
    '';
  }
```
```
$ nix-shell hie_ghc-mod.nix --run 'ghc-mod --version'
ghc-mod version 5.9.0.0 compiled by GHC 8.4.3
```
It is a bad hack, used to be [easier](https://github.com/domenkozar/hie-nix/issues/29), binary cache doesn't seem to be working but it still better than nothing

I have no idea why `hie` is able to get `ghc-mod` working but `nixpkgs` is not.
Maybe it is because different package source (stackage vs hackage).
