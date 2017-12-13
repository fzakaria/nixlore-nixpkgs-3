From: "Radivarig" <Radivarig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: *** abort because of serious configure-time warning from Cabal
Date: Wed, 13 Dec 2017 23:31:02 +0000
Message-ID: <32586.c351559079@nixpkgs.nixlore.dev>
In-Reply-To: <32586@nixpkgs.nixlore.dev>
References: <32586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32586#issuecomment-351559079
X-GitHub-Login: Radivarig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I'm trying to build `log-warper` which is part of another package. It builds when its `containers` dependency is set to `0.5.7.1` so the issue is bypassed when there is no above Cabal warning.

I've found [strictConfigurePhase](https://github.com/NixOS/nixpkgs/commit/631ad32b5dbde2bff2d935669c66ca561997b405) that could be set to false so that Cabal warning gets ignored but seems it's no longer in nixpkgs.

If for full scope you mean this, it still gives the same output.
```nix
{ nixpkgs ? <nixpkgs> }:
let
config = {
  packageOverrides = pkgs: {
    haskellPackages = pkgs.haskellPackages.override {
      overrides = new: old: {
      # ...
        log-warper = # ...
        # still requires these to be passed
        {
          fmt = new.fmt;
          universum = new.universum;
        };
      };
    };
  };
};
pkgs = import nixpkgs {inherit config;};
in {
  #...
}
```
Unless I'm missing something?

Ideally, I'd like to understand the need to throw error on multiple different versions. Nix seems like a perfect tool for having just that possible.
