From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/39] buildPythonPackage: use wheels internally
Date: Tue, 17 Nov 2015 10:53:13 +0000
Message-ID: <11086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11086
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wheels [PEP427](https://www.python.org/dev/peps/pep-0427/) are the new python packaging binary format. We should use wheels as that's where currently python packaging development is focused on and it's considered best practice toolchain. Wheels deprecate eggs.
### Changes
- pypy installs packages to $out/site-packages by default and we now respect that default
- introduce `bootstrapped-pip` package that includes a hand crafted pip+wheel packages needed in `buildPythonPackage`
- remove our ugly hack with inserting `setuptools` before `distutils` and use exact code that pip uses
- remove support for `.pth` recursive loader. This didn't work for last 2 years, it has a major startup time impact on binaries and it's not needed since all python interpreters now use `setup-hook` to set `$PYTHONPATH`
- deprecated `pythonPath` argument to `buildPythonPackage` since it's essentially the same as `propagatedBuildInputs`
- replace setup.py build/install commands with wheel equivalent
- removed `setupPyBuildFlags` since it no longer applies
- bump pypy to 4.0
-  script that raises a conflict if two or more versions of the same package are in $PYTHONPATH
### TODO
- [x] submit a PR upstream for the `pip install --prefix=` patch https://github.com/pypa/pip/pull/3252
- [x] support `setupPyBuildFlags`
- [x] test if [data_files are not installed at correct directory](https://bitbucket.org/pypa/wheel/issues/120/bdist_wheel-creates-a-wheel-that-installs) 
- [x] test pypy support
- [x] [make sure hydra builds all packages successfully](https://headcounter.org/hydra/jobset/iElectric/python-wip)
- [x] update documentation
- [x] fix `pip install -e --prefix`
### NOTES
- setuptools namespaces support is still broken, but that's not a regression
- I had to disable zc.recipe.egg due to a bug in setuptools (reported upstream)

cc @garbas @offlinehacker @FRidh @cillianderoiste @madjar @johbo @chaoflow @datakurre @adnelson 

Fixes https://github.com/NixOS/nixpkgs/issues/329

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11086
base-commit: d748ac851c164b1c76c8221194e7b6252d8fd557
