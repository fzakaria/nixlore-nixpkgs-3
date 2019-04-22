From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openblas: trouble with DYANAMIC_ARCH feature and bug in AVX512 code
Date: Mon, 22 Apr 2019 18:15:09 +0000
Message-ID: <59708.c485500046@nixpkgs.nixlore.dev>
In-Reply-To: <59708@nixpkgs.nixlore.dev>
References: <59708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59708#issuecomment-485500046
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thanks for the help. I use a an override such as this locally to fix the problem (a full version of it can be found here https://github.com/markuskowa/NixOS-QChem/blob/master/default.nix):
```
    openblasCompat = let 
      obMkfCleaner = makeFlags:
        map (x: if (x == "DYNAMIC_ARCH=1") then "DYNAMIC_ARCH=0" else
          if (x == "TARGET=ATHLON") then "TARGET=NEHALEM" else x
       ) makeFlags;

      in super.openblasCompat.overrideDerivation ( oa : {
         makeFlags = obMkfCleaner oa.makeFlags;
    })
```
It would be great if you could test the following on Ryzen:
1. See if the modified openblasCompat builds and passes its test suite.
2. Build a dependency such as scalapack and see if the testsuite passes.

Both derivations have check phases that do some basic numerical test. If there are incompatible instructions in the binaries it should show in the check phase. That would be a good first test.

I will try to come up with some nix expression that could be used as a more careful test. Given that we had trouble with openblas in the past it would make sense to have some form of extended test suite that could be used  for future updates also (and tested by several people on different CPU models).
