From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nbstripout: init at 0.3.0
Date: Mon, 08 May 2017 07:26:37 +0000
Message-ID: <25609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25609
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`nbstripout` is a useful filter for git when version controlling Jupyter notebooks.

This pull request also contains the required dependencies as separate commits. Is that ok, or should I open separate pull requests for each commit?

*NOTE: This is still work in progress. I'm getting a build error with nox-review. I opened this pull request to get some feedback how to fix that so I can finish this.*

When running nox-review, I get the following error:
```
Copying nbstripout.egg-info to build/bdist.linux-x86_64/wheel/nbstripout-0.3.0-py2.7.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/nbstripout-0.3.0.dist-info/WHEEL
installing
/tmp/nix-build-python2.7-nbstripout-0.3.0.drv-0/nbstripout-0.3.0/dist /tmp/nix-build-python2.7-nbstripout-0.3.0.drv-0/nbstripout-0.3.0
Download error on https://pypi.python.org/simple/pytest-runner/: [Errno -2] Name or service not known -- Some packages may not be found!
Couldn't find index page for 'pytest-runner' (maybe misspelled?)
Download error on https://pypi.python.org/simple/: [Errno -2] Name or service not known -- Some packages may not be found!
No local packages or working download links found for pytest-runner
Traceback (most recent call last):
  File "nix_run_setup.py", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 52, in <module>
    "Topic :: Software Development :: Version Control",
  File "/nix/store/ngfvnb22lh72z8prslmfdd2aiis5z08p-python3-3.5.3/lib/python3.5/distutils/core.py", line 108, in setup
    _setup_distribution = dist = klass(attrs)
  File "/nix/store/1mbjrzsq7rc6jb4wkcvdjgnqbhcm41jm-python2.7-setuptools-30.2.0/lib/python2.7/site-packages/setuptools-30.2.0-py2.7.egg/setuptools/dist.py", line 315, in __init__
  File "/nix/store/1mbjrzsq7rc6jb4wkcvdjgnqbhcm41jm-python2.7-setuptools-30.2.0/lib/python2.7/site-packages/setuptools-30.2.0-py2.7.egg/setuptools/dist.py", line 361, in fetch_build_eggs
  File "/nix/store/1mbjrzsq7rc6jb4wkcvdjgnqbhcm41jm-python2.7-setuptools-30.2.0/lib/python2.7/site-packages/setuptools-30.2.0-py2.7.egg/pkg_resources/__init__.py", line 846, in resolve
  File "/nix/store/1mbjrzsq7rc6jb4wkcvdjgnqbhcm41jm-python2.7-setuptools-30.2.0/lib/python2.7/site-packages/setuptools-30.2.0-py2.7.egg/pkg_resources/__init__.py", line 1118, in best_match
  File "/nix/store/1mbjrzsq7rc6jb4wkcvdjgnqbhcm41jm-python2.7-setuptools-30.2.0/lib/python2.7/site-packages/setuptools-30.2.0-py2.7.egg/pkg_resources/__init__.py", line 1130, in obtain
  File "/nix/store/1mbjrzsq7rc6jb4wkcvdjgnqbhcm41jm-python2.7-setuptools-30.2.0/lib/python2.7/site-packages/setuptools-30.2.0-py2.7.egg/setuptools/dist.py", line 429, in fetch_build_egg
  File "/nix/store/1mbjrzsq7rc6jb4wkcvdjgnqbhcm41jm-python2.7-setuptools-30.2.0/lib/python2.7/site-packages/setuptools-30.2.0-py2.7.egg/setuptools/command/easy_install.py", line 659, in easy_install
distutils.errors.DistutilsError: Could not find suitable distribution for Requirement.parse('pytest-runner')
builder for ‘/nix/store/frdmmw910nm2hd6mplv3g365q50qy9xx-python3.5-nbstripout-0.3.0.drv’ failed with exit code 1
error: build of ‘/nix/store/frdmmw910nm2hd6mplv3g365q50qy9xx-python3.5-nbstripout-0.3.0.drv’ failed
The invocation of "nix-build -A python27Packages.cram -A python35Packages.cram -A python27Packages.pytest-cram -A python27Packages.nbstripout -A python35Packages.pytest-cram -A python35Packages.nbstripout /etc/nixpkgs" failed
```
Why is it trying to download `pytest-runner` with `easy_install` as the package is already defined in `buildInputs`? I looked at other packages that use `pytestrunner` as a build input and they don't seem to do anything special, just add `pytestrunner` as a build input.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25609
base-commit: e2700861fb4b5598695209e631a22a2cd44bb2c9
