From: "KentJames" <KentJames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python36.pkgs.simplejson build fails on macOS
Date: Sun, 28 May 2017 07:59:44 +0000
Message-ID: <26171.c304499218@nixpkgs.nixlore.dev>
In-Reply-To: <26171@nixpkgs.nixlore.dev>
References: <26171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26171#issuecomment-304499218
X-GitHub-Login: KentJames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the terminal dump:
```
 post-installation fixup
stripping (with flags -S) in /nix/store/gx8zd4g78rm7zqymwj45c68j1kbg2j2x-python3.6-simplejson-3.8.1/lib
patching script interpreter paths in /nix/store/gx8zd4g78rm7zqymwj45c68j1kbg2j2x-python3.6-simplejson-3.8.1
running install tests
running test
/nix/store/y3w8qnkn9py20lb8kpipn0pr440h5zgp-python3.6-setuptools-30.2.0/lib/python3.6/site-packages/site.py:26: DeprecationWarning: the imp module is deprecated in favour of importlib; see the module's documentation for alternative uses
  import imp  # Avoid import loop in Python >= 3.3
...................................................F.................ss...................................................s
======================================================================
FAIL: test_floats (simplejson.tests.test_float.TestFloat)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/var/folders/by/mw_ml3rx2hg25s45hc_j5_fm0000gn/T/nix-build-python3.6-simplejson-3.8.1.drv-0/simplejson-3.8.1/simplejson/tests/test_float.py", line 26, in test_floats
    self.assertEqual(float(json.dumps(num)), num)
AssertionError: 1.9275814160560202e-50 != 1.9275814160560206e-50

----------------------------------------------------------------------
Ran 123 tests in 1.242s

FAILED (failures=1, skipped=3)
builder for ‘/nix/store/9w27l8pkp69rg1d9crc3jc3kycyi8ky2-python3.6-simplejson-3.8.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/pi8sjx92sfngaiw3rl6f4pwda543ajgi-python3.6-Sphinx-1.5.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/gmkdmmmf8hgnc6hziva1bz0lkna765yi-python3.6-matplotlib-2.0.0.drv’: 1 dependencies couldn't bebuilt
cannot build derivation ‘/nix/store/yssxvk459qx8crc340nwzx0c0q67spn3-python3-3.6.1-env.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/yssxvk459qx8crc340nwzx0c0q67spn3-python3-3.6.1-env.drv’ failed
```

It just looks like standard floating point rounding error to me.
