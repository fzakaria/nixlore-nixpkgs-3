From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make cross-compiling with the crossSystem argument work
Date: Sun, 11 Sep 2016 20:34:43 +0000
Message-ID: <18386.c246202826@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386#issuecomment-246202826
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My solution to libxml2 looks like this:

```
{ stdenv, lib, fetchurl, zlib, xz, python, findXMLCatalogs, libiconv, fetchpatch
, supportPython ? null }:

stdenv.mkDerivationWithCrossArg(cross:
  let
    supportPythonReally = if supportPython == null
                          then cross == null
                          else supportPython;
```

Here is my current TODO list of things to add to this pull request:
- [ ] Add mkDerivationWithCrossArg.
- [ ] Fix some more packages whose native derivations depended on the `crossSystem` argument.
- [ ] Find and fix all the Hydra jobs I broke in release-cross.nix.
- [ ] Test the armv7l bootstrap tools on a Raspberry Pi, and make sure my pull request does not introduce any regressions relative to the upstream commit it is based on. 
- [ ] Integrate my tests in `test/cross_system.nix` with `release-cross.nix` so they automatically get run by Hydra. Who besides me would like to be emailed when those tests fail?

After all that, I think this pull request would be ready to merge, unless you guys can think of some other important thing that needs to be verified or tested.
