From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add pythonPackages.root_numpy, bump python2Packages.rootpy
Date: Wed, 25 Oct 2017 01:33:16 +0000
Message-ID: <30780.c339185939@nixpkgs.nixlore.dev>
In-Reply-To: <30780@nixpkgs.nixlore.dev>
References: <30780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30780#issuecomment-339185939
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a test failure for `python36Packages.root_numpy`
```
======================================================================
ERROR: root_numpy (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: root_numpy
Traceback (most recent call last):
  File "/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/lib/python3.6/unittest/loader.py", line 462, in _find_test_path
    package = self._get_module_from_name(name)
  File "/nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/lib/python3.6/unittest/loader.py", line 369, in _get_module_from_name
    __import__(name)
  File "/tmp/nix-build-python3.6-root_numpy-4.7.3.drv-0/root_numpy-4.7.3/root_numpy/__init__.py", line 21, in <module>
    ROOT_VERSION = root_version_active()
  File "/tmp/nix-build-python3.6-root_numpy-4.7.3.drv-0/root_numpy-4.7.3/root_numpy/setup_utils.py", line 111, in root_version_active
    import ROOT
  File "/nix/store/j2bzxvy45331h8319dxs5ziyhrkq8i2w-root-6.10.08/lib/ROOT.py", line 24, in <module>
    import cppyy
  File "/nix/store/j2bzxvy45331h8319dxs5ziyhrkq8i2w-root-6.10.08/lib/cppyy.py", line 61, in <module>
    import libPyROOT as _backend
ImportError: dynamic module does not define module export function (PyInit_libPyROOT)
----------------------------------------------------------------------
Ran 1 test in 0.000s
FAILED (errors=1)
```
