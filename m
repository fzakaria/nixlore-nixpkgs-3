From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyprof2calltree: init at 1.4.3
Date: Mon, 29 Jan 2018 16:15:10 +0000
Message-ID: <34379.rc164480313@nixpkgs.nixlore.dev>
In-Reply-To: <34379.rc164449783@nixpkgs.nixlore.dev>
References: <34379@nixpkgs.nixlore.dev> <34379.rc164449783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34379#discussion_r164480313
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/pyprof2calltree/default.nix b/pkgs/development/tools/profiling/pyprof2calltree/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "1.4.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "38a0774f7716d5303d4c57ff89ec24258154942666e4404558f6ac10f8bb1e52";
> +  };
> +
> +  doCheck = false;

In pyprof2calltree clone:
```
$ nix-shell -p 'python27.withPackages(ps: with ps; [ setuptools ])'
$ which python
/nix/store/rmn08qyi17r6ngqvpa3d42c3bpg7bgk7-python-2.7.14-env/bin/python
$ python setup.py test
running test
running egg_info
writing pyprof2calltree.egg-info/PKG-INFO
writing top-level names to pyprof2calltree.egg-info/top_level.txt
writing dependency_links to pyprof2calltree.egg-info/dependency_links.txt
writing entry points to pyprof2calltree.egg-info/entry_points.txt
reading manifest file 'pyprof2calltree.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'pyprof2calltree.egg-info/SOURCES.txt'
running build_ext
test_direct_entries (test.test_integration.TestIntegration) ... ok
test_pstats_data (test.test_integration.TestIntegration) ... ok

----------------------------------------------------------------------
Ran 2 tests in 0.001s
```
OK

In nixpkgs clone:
```
$ nix-build -A pyprof2calltree
these derivations will be built:
  /nix/store/ydvv4c1725x997q34sygyz5fv7bwkli6-pyprof2calltree-1.4.3.drv
building path(s) ‘/nix/store/z0n3xayrgxx6y2ybfaifw0ayajsgsx52-pyprof2calltree-1.4.3’
unpacking sources
unpacking source archive /nix/store/s37xckpayjs978v3jq09abd2g47hp1ld-pyprof2calltree-1.4.3.tar.gz
source root is pyprof2calltree-1.4.3
setting SOURCE_DATE_EPOCH to timestamp 1501275086 of file pyprof2calltree-1.4.3/setup.cfg
patching sources
configuring
building
running bdist_wheel
running build
running build_py
creating build
creating build/lib
copying pyprof2calltree.py -> build/lib
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
copying build/lib/pyprof2calltree.py -> build/bdist.linux-x86_64/wheel
running install_egg_info
running egg_info
writing pyprof2calltree.egg-info/PKG-INFO
writing top-level names to pyprof2calltree.egg-info/top_level.txt
writing dependency_links to pyprof2calltree.egg-info/dependency_links.txt
writing entry points to pyprof2calltree.egg-info/entry_points.txt
reading manifest file 'pyprof2calltree.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'pyprof2calltree.egg-info/SOURCES.txt'
Copying pyprof2calltree.egg-info to build/bdist.linux-x86_64/wheel/pyprof2calltree-1.4.3-py2.7.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/pyprof2calltree-1.4.3.dist-info/WHEEL
creating '/tmp/nix-build-pyprof2calltree-1.4.3.drv-0/pyprof2calltree-1.4.3/dist/pyprof2calltree-1.4.3-py2-none-any.whl' and adding '.' to it
adding 'pyprof2calltree.py'
adding 'pyprof2calltree-1.4.3.dist-info/DESCRIPTION.rst'
adding 'pyprof2calltree-1.4.3.dist-info/entry_points.txt'
adding 'pyprof2calltree-1.4.3.dist-info/metadata.json'
adding 'pyprof2calltree-1.4.3.dist-info/top_level.txt'
adding 'pyprof2calltree-1.4.3.dist-info/zip-safe'
adding 'pyprof2calltree-1.4.3.dist-info/WHEEL'
adding 'pyprof2calltree-1.4.3.dist-info/METADATA'
adding 'pyprof2calltree-1.4.3.dist-info/RECORD'
installing
/tmp/nix-build-pyprof2calltree-1.4.3.drv-0/pyprof2calltree-1.4.3/dist /tmp/nix-build-pyprof2calltree-1.4.3.drv-0/pyprof2calltree-1.4.3
Processing ./pyprof2calltree-1.4.3-py2-none-any.whl
Installing collected packages: pyprof2calltree
Successfully installed pyprof2calltree-1.4.3
/tmp/nix-build-pyprof2calltree-1.4.3.drv-0/pyprof2calltree-1.4.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z0n3xayrgxx6y2ybfaifw0ayajsgsx52-pyprof2calltree-1.4.3
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z0n3xayrgxx6y2ybfaifw0ayajsgsx52-pyprof2calltree-1.4.3/lib  /nix/store/z0n3xayrgxx6y2ybfaifw0ayajsgsx52-pyprof2calltree-1.4.3/bin 
patching script interpreter paths in /nix/store/z0n3xayrgxx6y2ybfaifw0ayajsgsx52-pyprof2calltree-1.4.3
checking for references to /tmp/nix-build-pyprof2calltree-1.4.3.drv-0 in /nix/store/z0n3xayrgxx6y2ybfaifw0ayajsgsx52-pyprof2calltree-1.4.3...
wrapping `/nix/store/z0n3xayrgxx6y2ybfaifw0ayajsgsx52-pyprof2calltree-1.4.3/bin/pyprof2calltree'...
running install tests
running test
running egg_info
writing pyprof2calltree.egg-info/PKG-INFO
writing top-level names to pyprof2calltree.egg-info/top_level.txt
writing dependency_links to pyprof2calltree.egg-info/dependency_links.txt
writing entry points to pyprof2calltree.egg-info/entry_points.txt
reading manifest file 'pyprof2calltree.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'pyprof2calltree.egg-info/SOURCES.txt'
running build_ext
Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 44, in <module>
    'pyprof2calltree = pyprof2calltree:main',
  File "/nix/store/a4zb290zkx8avpand4a58ndci8ppczik-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/setuptools/__init__.py", line 129, in setup
    return distutils.core.setup(**attrs)
  File "/nix/store/87l8l9w3x8saxqz9sfcfw2i3jiilmxfi-python-2.7.14/lib/python2.7/distutils/core.py", line 151, in setup
    dist.run_commands()
  File "/nix/store/87l8l9w3x8saxqz9sfcfw2i3jiilmxfi-python-2.7.14/lib/python2.7/distutils/dist.py", line 953, in run_commands
    self.run_command(cmd)
  File "/nix/store/87l8l9w3x8saxqz9sfcfw2i3jiilmxfi-python-2.7.14/lib/python2.7/distutils/dist.py", line 972, in run_command
    cmd_obj.run()
  File "/nix/store/a4zb290zkx8avpand4a58ndci8ppczik-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/setuptools/command/test.py", line 226, in run
    self.run_tests()
  File "/nix/store/a4zb290zkx8avpand4a58ndci8ppczik-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/setuptools/command/test.py", line 248, in run_tests
    exit=False,
  File "/nix/store/87l8l9w3x8saxqz9sfcfw2i3jiilmxfi-python-2.7.14/lib/python2.7/unittest/main.py", line 94, in __init__
    self.parseArgs(argv)
  File "/nix/store/87l8l9w3x8saxqz9sfcfw2i3jiilmxfi-python-2.7.14/lib/python2.7/unittest/main.py", line 149, in parseArgs
    self.createTests()
  File "/nix/store/87l8l9w3x8saxqz9sfcfw2i3jiilmxfi-python-2.7.14/lib/python2.7/unittest/main.py", line 158, in createTests
    self.module)
  File "/nix/store/87l8l9w3x8saxqz9sfcfw2i3jiilmxfi-python-2.7.14/lib/python2.7/unittest/loader.py", line 130, in loadTestsFromNames
    suites = [self.loadTestsFromName(name, module) for name in names]
  File "/nix/store/87l8l9w3x8saxqz9sfcfw2i3jiilmxfi-python-2.7.14/lib/python2.7/unittest/loader.py", line 103, in loadTestsFromName
    return self.loadTestsFromModule(obj)
  File "/nix/store/a4zb290zkx8avpand4a58ndci8ppczik-python2.7-bootstrapped-pip-9.0.1/lib/python2.7/site-packages/setuptools/command/test.py", line 52, in loadTestsFromModule
    tests.append(self.loadTestsFromName(submodule))
  File "/nix/store/87l8l9w3x8saxqz9sfcfw2i3jiilmxfi-python-2.7.14/lib/python2.7/unittest/loader.py", line 91, in loadTestsFromName
    module = __import__('.'.join(parts_copy))
  File "/nix/store/87l8l9w3x8saxqz9sfcfw2i3jiilmxfi-python-2.7.14/lib/python2.7/test/regrtest.py", line 203, in <module>
    for module in sys.modules.itervalues():
RuntimeError: dictionary changed size during iteration
builder for ‘/nix/store/ydvv4c1725x997q34sygyz5fv7bwkli6-pyprof2calltree-1.4.3.drv’ failed with exit code 1
error: build of ‘/nix/store/ydvv4c1725x997q34sygyz5fv7bwkli6-pyprof2calltree-1.4.3.drv’ failed
```
