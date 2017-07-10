From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell library builds via cabal but not via nix
Date: Mon, 10 Jul 2017 10:45:54 +0000
Message-ID: <27170.c314071181@nixpkgs.nixlore.dev>
In-Reply-To: <27170@nixpkgs.nixlore.dev>
References: <27170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27170#issuecomment-314071181
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I very much appreciate your help :)

I am still not clear what I should put where. Here's my default.nix. Do I add something to this?

```
{ mkDerivation, ad, base, Chart, Chart-cairo, chart-unit
, colour, data-accessor, data-default-class, diagrams-lib, foldl
, lens, linear, mwc-probability, mwc-random, numhask, parallel
, parsec, primitive, protolude, reflection, stdenv, tdigest
, template-haskell, text, vector, vector-space
}:

mkDerivation {
pname = "numeric-ode";
doCheck = false;
version = "0.1.0.0";
src = ./.;
sha256 = "98ea6e4f216f2fb4b69fff9b3a44842c38686ca685f3f55dc48c5d3fb1107be4";
isLibrary = true;
isExecutable = true;
libraryHaskellDepends = [
base lens linear parallel parsec primitive template-haskell vector
 ];
executableHaskellDepends = [
ad base Chart Chart-cairo chart-unit colour data-accessor
data-default-class diagrams-lib foldl linear mwc-probability
mwc-random numhask primitive protolude reflection tdigest text
vector vector-space
 ];
description = "Integrators library";
license = stdenv.lib.licenses.bsd3;
}
```

And here is my config.nix. Or do I add something to this?

```
{ pkgs }:
{
  allowUnfree = true;

    packageOverrides = self: rec {

      haskellPackages = self.haskellPackages.override {
        overrides = hsSelf: hsSuper: {
          numhask = hsSelf.callPackage /Users/dom/Dropbox/Private/NumMethHaskell/numhask {};
          numhask-range = hsSelf.callPackage /Users/dom/Dropbox/Private/NumMethHaskell/numhask-range {};
          chart-unit = hsSelf.callPackage /Users/dom/Dropbox/Private/NumMethHaskell/chart-unit {};
          numeric-ode = hsSelf.callPackage /Users/dom/Dropbox/Private/NumMethHaskell/numeric-ode {};
        };
      };
    };
}
```
