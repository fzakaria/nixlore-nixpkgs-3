From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: example dont work in 15.17.1.4. Including a derivation using callPackage
Date: Mon, 28 Oct 2019 14:55:21 +0000
Message-ID: <72167.c546984659@nixpkgs.nixlore.dev>
In-Reply-To: <72167@nixpkgs.nixlore.dev>
References: <72167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72167#issuecomment-546984659
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works when i also specify fetchPypi in the overlay.
```
  nixpkgs.overlays = [
  (self: super:
  {
    toolz = super.callPackage ../../packages/toolz {
      fetchPypi = super.python35Packages.fetchPypi;
      buildPythonPackage = super.python35Packages.buildPythonPackage;
    };
  }
  )];
```
But the build of that package fails:
```
writing manifest file 'toolz.egg-info/SOURCES.txt'
running build_ext
Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 22, in <module>
    zip_safe=False)
  File "/nix/store/pky8wchkji14q3nabm7dps7c0frsqi0j-python3.5-setuptools-41.2.0/lib/python3.5/site-packages/setuptools-41.2.0-py3.5.egg/setuptools/__init__.py", line 145, in setup
  File "/nix/store/bmb13jiq3g1lslc7j42f4krh8n3shx0l-python3-3.5.7/lib/python3.5/distutils/core.py", line 148, in setup
    dist.run_commands()
  File "/nix/store/bmb13jiq3g1lslc7j42f4krh8n3shx0l-python3-3.5.7/lib/python3.5/distutils/dist.py", line 955, in run_commands
    self.run_command(cmd)
  File "/nix/store/bmb13jiq3g1lslc7j42f4krh8n3shx0l-python3-3.5.7/lib/python3.5/distutils/dist.py", line 974, in run_command
    cmd_obj.run()
  File "/nix/store/pky8wchkji14q3nabm7dps7c0frsqi0j-python3.5-setuptools-41.2.0/lib/python3.5/site-packages/setuptools-41.2.0-py3.5.egg/setuptools/command/test.py", line 229, in run
  File "/nix/store/pky8wchkji14q3nabm7dps7c0frsqi0j-python3.5-setuptools-41.2.0/lib/python3.5/site-packages/setuptools-41.2.0-py3.5.egg/setuptools/command/test.py", line 251, in run_tests
  File "/nix/store/bmb13jiq3g1lslc7j42f4krh8n3shx0l-python3-3.5.7/lib/python3.5/unittest/main.py", line 94, in __init__
    self.parseArgs(argv)
  File "/nix/store/bmb13jiq3g1lslc7j42f4krh8n3shx0l-python3-3.5.7/lib/python3.5/unittest/main.py", line 118, in parseArgs
    self._do_discovery(argv[2:])
  File "/nix/store/bmb13jiq3g1lslc7j42f4krh8n3shx0l-python3-3.5.7/lib/python3.5/unittest/main.py", line 229, in _do_discovery
    self.test = loader.discover(self.start, self.pattern, self.top)
  File "/nix/store/bmb13jiq3g1lslc7j42f4krh8n3shx0l-python3-3.5.7/lib/python3.5/unittest/loader.py", line 341, in discover
    tests = list(self._find_tests(start_dir, pattern))
  File "/nix/store/bmb13jiq3g1lslc7j42f4krh8n3shx0l-python3-3.5.7/lib/python3.5/unittest/loader.py", line 398, in _find_tests
    full_path, pattern, namespace)
  File "/nix/store/bmb13jiq3g1lslc7j42f4krh8n3shx0l-python3-3.5.7/lib/python3.5/unittest/loader.py", line 475, in _find_test_path
    tests = self.loadTestsFromModule(package, pattern=pattern)
  File "/nix/store/pky8wchkji14q3nabm7dps7c0frsqi0j-python3.5-setuptools-41.2.0/lib/python3.5/site-packages/setuptools-41.2.0-py3.5.egg/setuptools/command/test.py", line 55, in loadTestsFromModule
  File "/nix/store/bmb13jiq3g1lslc7j42f4krh8n3shx0l-python3-3.5.7/lib/python3.5/unittest/loader.py", line 153, in loadTestsFromName
    module = __import__(module_name)
  File "/build/toolz-0.7.4/toolz/curried/__init__.py", line 53, in <module>
    _curry_namespace(vars(toolz)),
  File "/build/toolz-0.7.4/toolz/curried/__init__.py", line 48, in _curry_namespace
    for name, f in ns.items() if '__' not in name
  File "/build/toolz-0.7.4/toolz/curried/__init__.py", line 48, in <genexpr>
    for name, f in ns.items() if '__' not in name
  File "/build/toolz-0.7.4/toolz/curried/__init__.py", line 42, in _should_curry
    return (callable(f) and _nargs(f) > 1 or f in do_curry)
  File "/build/toolz-0.7.4/toolz/curried/__init__.py", line 35, in _nargs
    return len(inspect.getargspec(f).args)
  File "/nix/store/bmb13jiq3g1lslc7j42f4krh8n3shx0l-python3-3.5.7/lib/python3.5/inspect.py", line 1050, in getargspec
    raise ValueError("Function has keyword-only arguments or annotations"
ValueError: Function has keyword-only arguments or annotations, use getfullargspec() API which can support them
builder for '/nix/store/bybr5zdsh78xn177l2pml2drrzh9np9p-python3.5-toolz-0.7.4.drv' failed with exit code 1
cannot build derivation '/nix/store/mgflkpv67krgjrig7qlkl4zy4sb0zdrk-system-path.drv': 1 dependencies couldn't be built
```
That's probably why the workaround in the nixpkgs package exists: https://github.com/NixOS/nixpkgs/blob/257c6529b1d6feefe118e150b3ed15c9cf005aa0/pkgs/development/python-modules/toolz/default.nix#L20

So we might use a different example here that works and is also simple to understand.
