From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: Fixed-point combinator
Date: Fri, 19 Aug 2016 12:33:58 +0000
Message-ID: <17428.c241006336@nixpkgs.nixlore.dev>
In-Reply-To: <17428@nixpkgs.nixlore.dev>
References: <17428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17428#issuecomment-241006336
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @FRidh: Is there any way I can help you with this PR ?

Thanks for the offer! The biggest issue at the moment is deciding on exactly how this should look like, before moving on.

> I would go with the following attributes hierarchy (inspired by haskell):

I considered that first (I just copied it as a starting point) but whereas Haskell has multiple compilers and multiple package sets, with Python we have multiple interpreters and only one package set. Therefore I dropped
```
pythonNew.interpreters.
pythonNew.packages.
```
and went with
```
pythonNew.<interpreter>.pkgs
```
instead.

> Finally, pythonNew.interpreters.cpython27 could be both an interpreter set (buildPythonPackage, mkDerivation, wrapPython, etc.) and a derivation. This is possible in nix, and would avoid the extra python field in pythonNew.interpreters.cpython27.python

Indeed, and that is basically what we do currently with the interpreters and `buildEnv` / `withPackages` added to the `passthru`. I like that, however, it doesn't make it possible to build an interpreter without a package set. I wonder whether that really would be a problem.
- `pythonNew.cpython27.pkgs` package set
- `pythonNew.cpython35.withPackages` to build an env with packages
- `pythonNew.pypy.buildEnv` to build an env
- `pythonNew.pypy27.executable` name of Python executable

Also, what do you think of actually putting the interpreters directly in top-level, that is, merging the two sets so we get `pkgs.cpython27.pkgs`
