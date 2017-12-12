From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages."check-manifest": How to wrap it properly?
Date: Tue, 12 Dec 2017 18:12:06 +0000
Message-ID: <32589.c351137164@nixpkgs.nixlore.dev>
In-Reply-To: <32589@nixpkgs.nixlore.dev>
References: <32589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32589#issuecomment-351137164
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Thanks you.

Now I understood that this cannot be automatic because "check-manifest" is used to execute arbitrary setup.py, which could include any imports. By default it uses the current python in path, which makes it work in normal properly in normal virtualenvs.

Yet, for my I own use, I can assume that setup.py always only requires setuptools.

I assume, ``python.buildEnv`` is the correct way to create a custom interpreter with required packages to use in substituteInPlace (and possibly to add that into propagatedBuildInputs to ensure it not being garbage collected). At least this worked for me...

``` nix
let cm_python = python.withPackages(ps: [ ps.setuptools ]); in
self: super: {
  "check-manifest" = super."check-manifest".overridePythonAttrs(old: {
    postPatch = ''
      substituteInPlace check_manifest.py --replace "..." "\"${cm_python.interpreter}\""
    '';
  });
}
```
