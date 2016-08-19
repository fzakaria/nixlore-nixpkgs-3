From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: Fixed-point combinator
Date: Fri, 19 Aug 2016 12:08:39 +0000
Message-ID: <17428.c241001573@nixpkgs.nixlore.dev>
In-Reply-To: <17428@nixpkgs.nixlore.dev>
References: <17428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17428#issuecomment-241001573
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, right now we have pythonNew.cpython.python.interpreter. Do you know what each attribute is? :smile:

I would go with the following attributes hierarchy (inspired by haskell):

```
pythonNew.interpreters.{cpythonXY,pypy,...}.{buildPythonPackage,mkDerivation,wrapPython,...}
pythonNew.packages.{cpythonXY,pypy,...}.{django_1_9,ipython,...}

pythonXXPackages -> pythonNew.packages.cpythonXX
pythonPackages -> python27Packages

pythonXX -> pythonNew.interpreters.cpythonXX
python -> python27
```

For completeness, you could even add cross-references:

```
pythonNew.interpreters.{cpythonXY,pypy,...}.pkgs == pythonNew.packages.{cpythonXY,pypy,...}
pythonNew.packages.{cpythonXY,pypy,...}.interpreter == pythonNew.interpreters.{cpythonXY,pypy,...}
```

Of course, this means that python.pkgs.interpreter.pkgs.interpreter is valid, but not necessarily a problem.

Finally, pythonNew.interpreters.cpython27 could be both an interpreter set (buildPythonPackage, mkDerivation, wrapPython, etc.) and a derivation. This is possible in nix, and would avoid the extra `python` field in `pythonNew.interpreters.cpython27.python`.

@FRidh: Is there any way I can help you with this PR ?
