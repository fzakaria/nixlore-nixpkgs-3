From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python35Packages.tornado fails to build
Date: Tue, 12 Apr 2016 17:15:55 +0000
Message-ID: <14634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14634
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is the traceback:
```
Traceback (most recent call last):
  File "nix_run_setup.py", line 6, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 173, in <module>
    **kwargs
  File "/nix/store/ggig9ccdxx7wfvkjjdv2rrk3878q5nhj-python3-3.5.1/lib/python3.5/distutils/core.py", line 148, in setup
    dist.run_commands()
  File "/nix/store/ggig9ccdxx7wfvkjjdv2rrk3878q5nhj-python3-3.5.1/lib/python3.5/distutils/dist.py", line 955, in run_commands
    self.run_command(cmd)
  File "/nix/store/ggig9ccdxx7wfvkjjdv2rrk3878q5nhj-python3-3.5.1/lib/python3.5/distutils/dist.py", line 974, in run_command
    cmd_obj.run()
  File "/nix/store/0wq9m1x1yx2bgin1cxbv71q24m6v1j83-python3.5m-setuptools-19.4/lib/python3.5/site-packages/setuptools-19.4-py3.5.egg/setuptools/command/test.py", line 159, in run
  File "/nix/store/0wq9m1x1yx2bgin1cxbv71q24m6v1j83-python3.5m-setuptools-19.4/lib/python3.5/site-packages/setuptools-19.4-py3.5.egg/setuptools/command/test.py", line 140, in with_project_on_sys_path
  File "/nix/store/0wq9m1x1yx2bgin1cxbv71q24m6v1j83-python3.5m-setuptools-19.4/lib/python3.5/site-packages/setuptools-19.4-py3.5.egg/setuptools/command/test.py", line 180, in run_tests
  File "/nix/store/ggig9ccdxx7wfvkjjdv2rrk3878q5nhj-python3-3.5.1/lib/python3.5/unittest/main.py", line 93, in __init__
    self.parseArgs(argv)
  File "/nix/store/ggig9ccdxx7wfvkjjdv2rrk3878q5nhj-python3-3.5.1/lib/python3.5/unittest/main.py", line 123, in parseArgs
    self._do_discovery([])
  File "/nix/store/ggig9ccdxx7wfvkjjdv2rrk3878q5nhj-python3-3.5.1/lib/python3.5/unittest/main.py", line 228, in _do_discovery
    self.test = loader.discover(self.start, self.pattern, self.top)
  File "/nix/store/ggig9ccdxx7wfvkjjdv2rrk3878q5nhj-python3-3.5.1/lib/python3.5/unittest/loader.py", line 341, in discover
    tests = list(self._find_tests(start_dir, pattern))
  File "/nix/store/ggig9ccdxx7wfvkjjdv2rrk3878q5nhj-python3-3.5.1/lib/python3.5/unittest/loader.py", line 398, in _find_tests
    full_path, pattern, namespace)
  File "/nix/store/ggig9ccdxx7wfvkjjdv2rrk3878q5nhj-python3-3.5.1/lib/python3.5/unittest/loader.py", line 475, in _find_test_path
    tests = self.loadTestsFromModule(package, pattern=pattern)
  File "/nix/store/0wq9m1x1yx2bgin1cxbv71q24m6v1j83-python3.5m-setuptools-19.4/lib/python3.5/site-packages/setuptools-19.4-py3.5.egg/setuptools/command/test.py", line 38, in loadTestsFromModule
  File "/nix/store/ggig9ccdxx7wfvkjjdv2rrk3878q5nhj-python3-3.5.1/lib/python3.5/unittest/loader.py", line 190, in loadTestsFromName
    return self.loadTestsFromModule(obj)
  File "/nix/store/0wq9m1x1yx2bgin1cxbv71q24m6v1j83-python3.5m-setuptools-19.4/lib/python3.5/site-packages/setuptools-19.4-py3.5.egg/setuptools/command/test.py", line 38, in loadTestsFromModule
  File "/nix/store/ggig9ccdxx7wfvkjjdv2rrk3878q5nhj-python3-3.5.1/lib/python3.5/unittest/loader.py", line 153, in loadTestsFromName
    module = __import__(module_name)
  File "/tmp/nix-build-python3.5-tornado-4.2.1.drv-0/tornado-4.2.1/tornado/platform/windows.py", line 7, in <module>
    import ctypes.wintypes
  File "/nix/store/ggig9ccdxx7wfvkjjdv2rrk3878q5nhj-python3-3.5.1/lib/python3.5/ctypes/wintypes.py", line 20, in <module>
    class VARIANT_BOOL(ctypes._SimpleCData):
ValueError: _type_ 'v' not supported
```
doing anything with `tornado/platform/windows.py` seems obviously wrong.
Python3.4 seems to build fine.

This causes a build failure for reverse-depends packages like urllib3... urllib3's tests are disabled on Python3, and tornado is only a test dependency, which can thus be safely removed.

I also tried to upgrade to Tornado 4.3, but the error is still there.

I tried to simply remove the tornado dependency by overriding it with
```
urllib3_ = pkgs.stdenv.lib.overrideDerivation pkgs.python35Packages.urllib3 (oldAttrs: {
  nativeBuildInputs = with pkgs.python35Packages; [ coverage mock nose ];
});
```
But I get this weird error:
```
cat: test-requirements.txt: No such file or directory
building
usage: nix_run_setup.py [global_opts] cmd1 [cmd1_opts] [cmd2 [cmd2_opts] ...]
  or: nix_run_setup.py --help [cmd1 cmd2 ...]
  or: nix_run_setup.py --help-commands
  or: nix_run_setup.py cmd --help

error: invalid command 'bdist_wheel'
```
(I sorted it out by completely duplicating the urllib3 definition, if you have any suggestions, please chime in)
### Steps to reproduce
```
nix-env -f '<nixpkgs>' -iA python35Packages.tornado
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

Ubuntu 16.04
- Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

git trunk

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14634
