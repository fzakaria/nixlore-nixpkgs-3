From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.postgrest broken
Date: Mon, 24 Jun 2019 14:14:26 +0000
Message-ID: <37442.c505028634@nixpkgs.nixlore.dev>
In-Reply-To: <37442@nixpkgs.nixlore.dev>
References: <37442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37442#issuecomment-505028634
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After tinkering around a bit I got the new [0.6.0](https://github.com/PostgREST/postgrest/releases/tag/v6.0.0) version working, which is not yet released on hackage. Here's a file to build it:

```nix
let

  overlay = self: super: let hlib = super.haskell.lib; in {
    haskellPackages = super.haskellPackages.override (old: {
      overrides = super.lib.composeExtensions (old.overrides or (self: super: {})) (hself: hsuper: {
        hasql_1_4 = hlib.dontCheck hsuper.hasql_1_4;
        hasql-transaction_0_7_2 = hlib.dontCheck (hsuper.hasql-transaction_0_7_2.override {
          hasql = hself.hasql_1_4;
        });

        postgrest = hlib.dontCheck (hlib.doJailbreak (hsuper.callCabal2nix "postgrest" (pkgs.fetchFromGitHub {
          owner = "PostgREST";
          repo = "postgrest";
          rev = "v6.0.0";
          sha256 = "0qbqnpcapnqfxcrllkczi5k0hgi6sd51g0phgrh27gqs9zs5ipwx";
        }) {
          hasql-pool = hlib.unmarkBroken (hlib.dontCheck (hself.hasql-pool.override {
            hasql = hself.hasql_1_4;
          }));
          hasql = hself.hasql_1_4;
          hasql-transaction = hself.hasql-transaction_0_7_2;
        }));
      });
    });
  };

  pkgs = import (fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/tarball/7ca7d3fc236c4015e0fa65d5a919a29ed4fcab21";
    sha256 = "1l8plp2bk6b2dj6lx5qkn8x7wablr7plhjsxgnsp0fvj96wflpwb";
  }) {
    overlays = [ overlay ];
  };


in pkgs.haskellPackages.postgrest
```
