From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mesa: init at 0.8.6
Date: Sat, 19 Oct 2019 15:58:02 +0000
Message-ID: <71244.c544164460@nixpkgs.nixlore.dev>
In-Reply-To: <71244@nixpkgs.nixlore.dev>
References: <71244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71244#issuecomment-544164460
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

figured it out, pyside is importing the mesa package, before it was getting it from the pkgs package scope, but now it's finding in python packages.

```
$ rg "mesa "
pyside/default.nix
1:{ lib, fetchurl, cmake, buildPythonPackage, pysideGeneratorrunner, pysideShiboken, qt4, mesa }:
18:  buildInputs = [ mesa ];
```

do you mind adding doing:
```
  pyside = callPackage ../development/python-modules/pyside {
    inherit (pkgs) mesa;
  };
```
to top-level/python-modules.nix and naming it: `pythonPackages.pyside: inherit mesa from pkgs`
