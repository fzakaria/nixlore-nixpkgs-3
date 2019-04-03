From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Wed, 03 Apr 2019 21:06:34 +0000
Message-ID: <43795.c479658973@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-479658973
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crossOverlays make this much less painful:
```
{
  fFunctionSections = import <nixpkgs> {
    crossOverlays = [
      (import <nixpkgs/pkgs/top-level/static.nix>)
      (self: super: {
        stdenv = super.stdenv // {
          mkDerivation = args: super.stdenv.mkDerivation (args // {
            NIX_CFLAGS_COMPILE = toString (args.NIX_CFLAGS_COMPILE or "") + " -ffunction-sections";
          });
        };
      })
    ];
  };
  fnoFunctionSections = import ./. {
    crossOverlays = [
      (import <nixpkgs/pkgs/top-level/static.nix>)
    ];
  };
}
```
and then: ```for f in $(nix-build test.nix -A fnoFunctionSections.hello -A fFunctionSections.hello); do ls -l $f/bin/hello; done```
It looks like nixpkgs has it on by default.

Other cool stuff is possible. For instance enable debug info:
```
import <nixpkgs> {
    crossOverlays = [
      (self: super: {
        stdenv = super.stdenvAdapters.keepDebugInfo super.stdenv;
      })
    ];
}
```
