From: "shosti" <shosti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python37Packages.thinc fails to build on unstable
Date: Thu, 21 Mar 2019 19:22:13 +0000
Message-ID: <58069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58069
X-GitHub-Login: shosti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `python37Packages.thinc` packages fails to build on a recent `unstable` with the following error:
```
installing 'python3.7-thinc-6.12.1'
these derivations will be built:
  /nix/store/z05sh38aniryg6s7vhx9sfbv2bzjw72x-python3.7-thinc-6.12.1.drv
building '/nix/store/z05sh38aniryg6s7vhx9sfbv2bzjw72x-python3.7-thinc-6.12.1.drv'...
unpacking sources
unpacking source archive /nix/store/bx3caw82qi9k9x11142br29jn5q0qcdh-thinc-6.12.1.tar.gz
source root is thinc-6.12.1
setting SOURCE_DATE_EPOCH to timestamp 1543598107 of file thinc-6.12.1/thinc.egg-info/top_level.txt
patching sources
configuring
building
Download error on https://pypi.org/simple/wheel/: [Errno -2] Name or service not known -- Some packages may not be found!
Download error on https://pypi.org/simple/: [Errno -2] Name or service not known -- Some packages may not be found!
No local packages or working download links found for wheel<0.33.0,>=0.32.0
Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 211, in <module>
    setup_package()
  File "setup.py", line 206, in setup_package
    'build_ext': build_ext_subclass},
  File "/nix/store/pv9x3fbb3nww5gd3shvhdj9scra7bc68-python3.7-bootstrapped-pip-19.0.3/lib/python3.7/site-packages/setuptools/__init__.py", line 144, in setup
    _install_setup_requires(attrs)
  File "/nix/store/pv9x3fbb3nww5gd3shvhdj9scra7bc68-python3.7-bootstrapped-pip-19.0.3/lib/python3.7/site-packages/setuptools/__init__.py", line 139, in _install_setup_requires
    dist.fetch_build_eggs(dist.setup_requires)
  File "/nix/store/pv9x3fbb3nww5gd3shvhdj9scra7bc68-python3.7-bootstrapped-pip-19.0.3/lib/python3.7/site-packages/setuptools/dist.py", line 724, in fetch_build_eggs
    replace_conflicting=True,
  File "/nix/store/pv9x3fbb3nww5gd3shvhdj9scra7bc68-python3.7-bootstrapped-pip-19.0.3/lib/python3.7/site-packages/pkg_resources/__init__.py", line 782, in resolve
    replace_conflicting=replace_conflicting
  File "/nix/store/pv9x3fbb3nww5gd3shvhdj9scra7bc68-python3.7-bootstrapped-pip-19.0.3/lib/python3.7/site-packages/pkg_resources/__init__.py", line 1065, in best_match
    return self.obtain(req, installer)
  File "/nix/store/pv9x3fbb3nww5gd3shvhdj9scra7bc68-python3.7-bootstrapped-pip-19.0.3/lib/python3.7/site-packages/pkg_resources/__init__.py", line 1077, in obtain
    return installer(requirement)
  File "/nix/store/pv9x3fbb3nww5gd3shvhdj9scra7bc68-python3.7-bootstrapped-pip-19.0.3/lib/python3.7/site-packages/setuptools/dist.py", line 791, in fetch_build_egg
    return cmd.easy_install(req)
  File "/nix/store/pv9x3fbb3nww5gd3shvhdj9scra7bc68-python3.7-bootstrapped-pip-19.0.3/lib/python3.7/site-packages/setuptools/command/easy_install.py", line 673, in easy_install
    raise DistutilsError(msg)
distutils.errors.DistutilsError: Could not find suitable distribution for Requirement.parse('wheel<0.33.0,>=0.32.0')
builder for '/nix/store/z05sh38aniryg6s7vhx9sfbv2bzjw72x-python3.7-thinc-6.12.1.drv' failed with exit code 1
error: build of '/nix/store/z05sh38aniryg6s7vhx9sfbv2bzjw72x-python3.7-thinc-6.12.1.drv' failed
```
### Steps to reproduce

- `nix-env -iA nixos.python37Packages.thinc`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.29, NixOS, 19.09pre173080.1222e289b50 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre173080.1222e289b50, nixos-18.09-18.09.2366.45456fecc74"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58069
