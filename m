From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow build fails on master
Date: Thu, 08 Feb 2018 22:35:04 +0000
Message-ID: <31492.c364272063@nixpkgs.nixlore.dev>
In-Reply-To: <31492@nixpkgs.nixlore.dev>
References: <31492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31492#issuecomment-364272063
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyp Although your PR is closed, regarding Numpy: you could override numpy in the tensorflow derivation, e.g.
```nix
let
  numpy_1_14 = numpy.overridePythonAttrs(oldAttrs: rec {
    version = "1.14.0";
    pname = "numpy";
    name = "${pname}-${version}";
    src = python.pkgs.fetchPypi {
      inherit pname version;
      extension = "zip";
      sha256 = "1ywrq31sy8hkgis1sv9kgac53v2478r1i01442s0f8r1bf9l7rix";
    };
  });
in
  ...
   buildInputs = [ numpy_1_14 ];
  ...
```
Hacky but it should work. I'm going to try and tackle building it this weekend as I have a project which depends on it.

Regarding the sha not triggering a re-fetch, it does that on fetchurl and fetchFromGithub as well. If the sha is the same there isn't any reason to try fetching again. I usually change the sha by one character to get it to re-fetch and print the actual hash (for quick testing); so you can copy the actual sha from the mismatch error that gets printed.
