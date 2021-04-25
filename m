From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scikit-survival: init at 0.11
Date: Sun, 25 Apr 2021 22:51:29 +0000
Message-ID: <82410.c826402669@nixpkgs.nixlore.dev>
In-Reply-To: <82410@nixpkgs.nixlore.dev>
References: <82410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82410#issuecomment-826402669
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail, e.g.
```
$ nix-build . -A python3Packages.scikit-survival
...
_____________________ ERROR collecting tests/test_tree.py ______________________
ImportError while importing test module '/build/scikit-survival-0.15.0.post0/tests/test_tree.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/python3.8/importlib/__init__.py:127: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_tree.py:13: in <module>
    from sksurv.tree import SurvivalTree
sksurv/tree/__init__.py:1: in <module>
    from .tree import SurvivalTree  # noqa: F401
sksurv/tree/tree.py:15: in <module>
    from ._criterion import LogrankCriterion
E   ModuleNotFoundError: No module named 'sksurv.tree._criterion'
```
Basically, it seems it does not cythonize. If I do
```
$ nix-shell . -A python3Packages.scikit-survival
[nix-shell] $ genericBuild
```
I can see that the `.pyx` do not get cynthonize (no .py files in build output, hence the import errors).

The `setup.py` does have a specific mechanism for extension, but editing it to display the list of extensions seem to show that they are defined and go through the `cynthonize` call.

I'm a but lost here, it's beyond what I know about nixpkgs/python/cython
