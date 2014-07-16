From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build fails for cabal packages with conditionals in test suites
Date: Wed, 16 Jul 2014 10:17:59 +0000
Message-ID: <3283.c49146342@nixpkgs.nixlore.dev>
In-Reply-To: <3283@nixpkgs.nixlore.dev>
References: <3283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3283#issuecomment-49146342
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, `buildLocalCabal` run jailbreak-cabal by default, and that tool can't cope with the Cabal file correctly. You can disable this behavior by changing default.nix as follows:
```
{ pkgs ? import <nixpkgs> {}, src ? ./. } :
{
    build = pkgs.haskellPackages.buildLocalCabalWithArgs {
      inherit src;
      name = "nix-cabal-bug";
      cabalDrvArgs = { jailbreak = false; };
    };
}
```
Passing `cabalDrvArgs = {};` would work, too, of course. What matters is that the default argument passed by `buildLocalCabal` is overriden.
