From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `intero` is broken: `stack` cannot run `intero`
Date: Thu, 26 Jan 2017 09:48:12 +0000
Message-ID: <21495.c275347454@nixpkgs.nixlore.dev>
In-Reply-To: <21495@nixpkgs.nixlore.dev>
References: <21495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21495#issuecomment-275347454
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PierreR, I have since faced the same issue, actually -- and it appears there is a solution:
instead of adding `pkgs.stack` and `ghc.intero` to the `buildInputs` of your derivation (in your default.nix), add them via `haskell.lib.addBuildTools` in your `shell.nix`:
```
let
  ghc = ...
in
  (haskell.lib.addBuildTools
  (ghc.callPackage (import ./.) { })
  [ pkgs.cabal-install
    pkgs.stack
    ghc.halive
    ghc.intero
  ]).env
