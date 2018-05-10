From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pythonPackages.outcome, pythonPackages.trio
Date: Thu, 10 May 2018 20:20:25 +0000
Message-ID: <40191.c388173455@nixpkgs.nixlore.dev>
In-Reply-To: <40191@nixpkgs.nixlore.dev>
References: <40191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40191#issuecomment-388173455
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
running install tests
running test
running egg_info
writing trio.egg-info/PKG-INFO
writing dependency_links to trio.egg-info/dependency_links.txt
writing requirements to trio.egg-info/requires.txt
writing top-level names to trio.egg-info/top_level.txt
reading manifest file 'trio.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching '*.pem' under directory 'trio/tests/test_ssl_certs'
no previously-included directories found matching 'docs/build'
writing manifest file 'trio.egg-info/SOURCES.txt'
running build_ext
Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 113, in <module>
    "Framework :: Trio",
  File "/nix/store/0082j66l4lm1klkpk09jf82iixb8dl18-python3.6-bootstrapped-pip-9.0.3/lib/python3.6/site-packages/setuptools/__init__.py", line 129, in setup
    return distutils.core.setup(**attrs)
  File "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/lib/python3.6/distutils/core.py", line 148, in setup
    dist.run_commands()
  File "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/lib/python3.6/distutils/dist.py", line 955, in run_commands
    self.run_command(cmd)
  File "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/lib/python3.6/distutils/dist.py", line 974, in run_command
    cmd_obj.run()
  File "/nix/store/0082j66l4lm1klkpk09jf82iixb8dl18-python3.6-bootstrapped-pip-9.0.3/lib/python3.6/site-packages/setuptools/command/test.py", line 226, in run
    self.run_tests()
  File "/nix/store/0082j66l4lm1klkpk09jf82iixb8dl18-python3.6-bootstrapped-pip-9.0.3/lib/python3.6/site-packages/setuptools/command/test.py", line 248, in run_tests
    exit=False,
  File "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/lib/python3.6/unittest/main.py", line 94, in __init__
    self.parseArgs(argv)
  File "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/lib/python3.6/unittest/main.py", line 118, in parseArgs
    self._do_discovery(argv[2:])
  File "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/lib/python3.6/unittest/main.py", line 229, in _do_discovery
    self.test = loader.discover(self.start, self.pattern, self.top)
  File "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/lib/python3.6/unittest/loader.py", line 341, in discover
    tests = list(self._find_tests(start_dir, pattern))
  File "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/lib/python3.6/unittest/loader.py", line 398, in _find_tests
    full_path, pattern, namespace)
  File "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/lib/python3.6/unittest/loader.py", line 475, in _find_test_path
    tests = self.loadTestsFromModule(package, pattern=pattern)
  File "/nix/store/0082j66l4lm1klkpk09jf82iixb8dl18-python3.6-bootstrapped-pip-9.0.3/lib/python3.6/site-packages/setuptools/command/test.py", line 52, in loadTestsFromModule
    tests.append(self.loadTestsFromName(submodule))
  File "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/lib/python3.6/unittest/loader.py", line 190, in loadTestsFromName
    return self.loadTestsFromModule(obj)
  File "/nix/store/0082j66l4lm1klkpk09jf82iixb8dl18-python3.6-bootstrapped-pip-9.0.3/lib/python3.6/site-packages/setuptools/command/test.py", line 52, in loadTestsFromModule
    tests.append(self.loadTestsFromName(submodule))
  File "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/lib/python3.6/unittest/loader.py", line 153, in loadTestsFromName
    module = __import__(module_name)
  File "/build/trio-0.4.0/trio/tests/test_socket.py", line 8, in <module>
    from .._core.tests.tutil import need_ipv6
  File "/build/trio-0.4.0/trio/_core/tests/tutil.py", line 10, in <module>
    not pytest.config.getoption("--run-slow", True),
AttributeError: module 'pytest' has no attribute 'config'
builder for '/nix/store/vc6ih2pz2fppahba3yz36bdkgjm8fxxs-python3.6-trio-0.4.0.drv' failed with exit code 1
error: build of '/nix/store/vc6ih2pz2fppahba3yz36bdkgjm8fxxs-python3.6-trio-0.4.0.drv' failed
```
Other than that, it works:
```
sbaugh@sbaugh-sandbox ~/.local/src/nixpkgs $ nix run '(import ./. {}).python36.withPackages (ps: [ps.trio])' -c python -c 'import trio; trio.run(trio.sleep, 1); print("works!")'
works!
```
(don't merge yet though)
