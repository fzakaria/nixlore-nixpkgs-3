From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideCabal calls nest in an unexpected way
Date: Thu, 17 Sep 2015 05:07:30 +0000
Message-ID: <9871.c140971325@nixpkgs.nixlore.dev>
In-Reply-To: <9871@nixpkgs.nixlore.dev>
References: <9871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9871#issuecomment-140971325
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solution:
```
      mkDerivationX = ...
      mkDerivation = stdenv.lib.makeOverridable mkDerivationX;
      overrideCabal = drv: f: drv.override (args: args // {
        mkDerivation = drv: (args.mkDerivation drv).override f;
      });
```
Test:
```
with import ./. {};
rec {
  super = haskellPackages;
  overrideCabal = drv: f: drv.override (args: args // {
    mkDerivation = drv: (args.mkDerivation drv).override f;
  });
  foo  = overrideCabal super.AES (drv: { executableHaskellDepends = [ 123 ]; });
  foo2 = overrideCabal foo (drv: { executableHaskellDepends = []; });
$ nix-instantiate --eval test.txt  -A super.AES.propagatedNativeBuildInputs
[ null null <CODE> <CODE> <CODE> null ]
$ nix-instantiate --eval test.txt  -A foo.propagatedNativeBuildInputs
[ null null <CODE> <CODE> <CODE> null 123 ]
$ nix-instantiate --eval test.txt  -A foo2.propagatedNativeBuildInputs
[ null null <CODE> <CODE> <CODE> null ]
```
On another note, it would be much more convenient if haskellPackages.overrideCabal existed. There are too many copies of overrideCabal as-is...
