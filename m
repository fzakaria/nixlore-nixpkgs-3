From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.pysmt: init at 0.8.0
Date: Thu, 19 Sep 2019 16:30:46 +0000
Message-ID: <68422.c533209865@nixpkgs.nixlore.dev>
In-Reply-To: <68422@nixpkgs.nixlore.dev>
References: <68422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68422#issuecomment-533209865
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is something strange happening:
  * `nix-build -A pythonPackages.PySMT` builds fine
  * `nix-build -A python3Packages.PySMT` triggers an error

  See stack trace
```
these derivations will be built:
  /nix/store/35vhwb3c4zyvrgq0annx64l3ibi9r78k-python3.7-PySMT-unstable-2019-09-03.drv
building '/nix/store/35vhwb3c4zyvrgq0annx64l3ibi9r78k-python3.7-PySMT-unstable-2019-09-03.drv'...
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
unpacking sources
unpacking source archive /nix/store/wckwlj4vnvlp03gg43rb38j917jvfaxr-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/shell.py
patching sources
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/pysmt
copying [...]
running egg_info
creating PySMT.egg-info
writing PySMT.egg-info/PKG-INFO
writing dependency_links to PySMT.egg-info/dependency_links.txt
writing entry points to PySMT.egg-info/entry_points.txt
writing requirements to PySMT.egg-info/requires.txt
writing top-level names to PySMT.egg-info/top_level.txt
writing manifest file 'PySMT.egg-info/SOURCES.txt'
reading manifest file 'PySMT.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'PySMT.egg-info/SOURCES.txt'
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/pysmt
copying [...]
running install_scripts
adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
adding license file "NOTICE" (matched pattern "NOTICE*")
creating build/bdist.linux-x86_64/wheel/PySMT-0.8.1.dev1.dist-info/WHEEL
creating 'dist/PySMT-0.8.1.dev1-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding [...]
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsInstallPhase
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./PySMT-0.8.1.dev1-py3-none-any.whl
Requirement already satisfied: six in /nix/store/zljrawcjp2r88lvmpy70pqxiyadp64b5-python3.7-six-1.12.0/lib/python3.7/site-packages (from PySMT==0.8.1.dev1) (1.12.0)
Installing collected packages: PySMT
  WARNING: The script pysmt-install is installed in '/nix/store/q9s32sfpdzg4pgqf5xnvgk846nicmnc3-python3.7-PySMT-unstable-2019-09-03/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed PySMT-0.8.1.dev1
/build/source
Finished executing pipInstallPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q9s32sfpdzg4pgqf5xnvgk846nicmnc3-python3.7-PySMT-unstable-2019-09-03
strip is /nix/store/cl1i6bfqnx48ipakj4px7pb1babzs23j-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q9s32sfpdzg4pgqf5xnvgk846nicmnc3-python3.7-PySMT-unstable-2019-09-03/lib  /nix/store/q9s32sfpdzg4pgqf5xnvgk846nicmnc3-python3.7-PySMT-unstable-2019-09-03/bin
patching script interpreter paths in /nix/store/q9s32sfpdzg4pgqf5xnvgk846nicmnc3-python3.7-PySMT-unstable-2019-09-03
checking for references to /build/ in /nix/store/q9s32sfpdzg4pgqf5xnvgk846nicmnc3-python3.7-PySMT-unstable-2019-09-03...
Rewriting #!/nix/store/k0igqpz995nmxwf6piyd5jjpcc7gcnyc-python3-3.7.4/bin/python3.7 to #!/nix/store/k0igqpz995nmxwf6piyd5jjpcc7gcnyc-python3-3.7.4
wrapping `/nix/store/q9s32sfpdzg4pgqf5xnvgk846nicmnc3-python3.7-PySMT-unstable-2019-09-03/bin/pysmt-install'...
running install tests
no Makefile or custom buildPhase, doing nothing
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
setuptoolsCheckPhase
Executing setuptoolsCheckPhase
running test
running egg_info
writing PySMT.egg-info/PKG-INFO
writing dependency_links to PySMT.egg-info/dependency_links.txt
writing entry points to PySMT.egg-info/entry_points.txt
writing requirements to PySMT.egg-info/requires.txt
writing top-level names to PySMT.egg-info/top_level.txt
reading manifest file 'PySMT.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'PySMT.egg-info/SOURCES.txt'
running build_ext
Traceback (most recent call last):
  File "/build/source/pysmt/solvers/bdd.py", line 23, in <module>
    import repycudd
ModuleNotFoundError: No module named 'repycudd'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 65, in <module>
    'pysmt-install = pysmt.cmd.install:main',
  File "/nix/store/6wihp44ygcykcx1bjc0kly3d4lzx5qj1-python3.7-setuptools-41.2.0/lib/python3.7/site-packages/setuptools-41.2.0-py3.7.egg/setuptools/__init__.py", line 145, in setup
  File "/nix/store/k0igqpz995nmxwf6piyd5jjpcc7gcnyc-python3-3.7.4/lib/python3.7/distutils/core.py", line 148, in setup
    dist.run_commands()
  File "/nix/store/k0igqpz995nmxwf6piyd5jjpcc7gcnyc-python3-3.7.4/lib/python3.7/distutils/dist.py", line 966, in run_commands
    self.run_command(cmd)
  File "/nix/store/k0igqpz995nmxwf6piyd5jjpcc7gcnyc-python3-3.7.4/lib/python3.7/distutils/dist.py", line 985, in run_command
    cmd_obj.run()
  File "/nix/store/6wihp44ygcykcx1bjc0kly3d4lzx5qj1-python3.7-setuptools-41.2.0/lib/python3.7/site-packages/setuptools-41.2.0-py3.7.egg/setuptools/command/test.py", line 229, in run
  File "/nix/store/6wihp44ygcykcx1bjc0kly3d4lzx5qj1-python3.7-setuptools-41.2.0/lib/python3.7/site-packages/setuptools-41.2.0-py3.7.egg/setuptools/command/test.py", line 251, in run_tests
  File "/nix/store/k0igqpz995nmxwf6piyd5jjpcc7gcnyc-python3-3.7.4/lib/python3.7/unittest/main.py", line 100, in __init__
    self.parseArgs(argv)
  File "/nix/store/k0igqpz995nmxwf6piyd5jjpcc7gcnyc-python3-3.7.4/lib/python3.7/unittest/main.py", line 124, in parseArgs
    self._do_discovery(argv[2:])
  File "/nix/store/k0igqpz995nmxwf6piyd5jjpcc7gcnyc-python3-3.7.4/lib/python3.7/unittest/main.py", line 244, in _do_discovery
    self.createTests(from_discovery=True, Loader=Loader)
  File "/nix/store/k0igqpz995nmxwf6piyd5jjpcc7gcnyc-python3-3.7.4/lib/python3.7/unittest/main.py", line 154, in createTests
    self.test = loader.discover(self.start, self.pattern, self.top)
  File "/nix/store/k0igqpz995nmxwf6piyd5jjpcc7gcnyc-python3-3.7.4/lib/python3.7/unittest/loader.py", line 349, in discover
    tests = list(self._find_tests(start_dir, pattern))
  File "/nix/store/k0igqpz995nmxwf6piyd5jjpcc7gcnyc-python3-3.7.4/lib/python3.7/unittest/loader.py", line 406, in _find_tests
    full_path, pattern, namespace)
  File "/nix/store/k0igqpz995nmxwf6piyd5jjpcc7gcnyc-python3-3.7.4/lib/python3.7/unittest/loader.py", line 483, in _find_test_path
    tests = self.loadTestsFromModule(package, pattern=pattern)
  File "/nix/store/6wihp44ygcykcx1bjc0kly3d4lzx5qj1-python3.7-setuptools-41.2.0/lib/python3.7/site-packages/setuptools-41.2.0-py3.7.egg/setuptools/command/test.py", line 55, in loadTestsFromModule
  File "/nix/store/k0igqpz995nmxwf6piyd5jjpcc7gcnyc-python3-3.7.4/lib/python3.7/unittest/loader.py", line 191, in loadTestsFromName
    return self.loadTestsFromModule(obj)
  File "/nix/store/6wihp44ygcykcx1bjc0kly3d4lzx5qj1-python3.7-setuptools-41.2.0/lib/python3.7/site-packages/setuptools-41.2.0-py3.7.egg/setuptools/command/test.py", line 55, in loadTestsFromModule
  File "/nix/store/k0igqpz995nmxwf6piyd5jjpcc7gcnyc-python3-3.7.4/lib/python3.7/unittest/loader.py", line 154, in loadTestsFromName
    module = __import__(module_name)
  File "/build/source/pysmt/solvers/bdd.py", line 25, in <module>
    raise SolverAPINotFound
pysmt.exceptions.SolverAPINotFound
builder for '/nix/store/35vhwb3c4zyvrgq0annx64l3ibi9r78k-python3.7-PySMT-unstable-2019-09-03.drv' failed with exit code 1
error: build of '/nix/store/35vhwb3c4zyvrgq0annx64l3ibi9r78k-python3.7-PySMT-unstable-2019-09-03.drv' failed
```
