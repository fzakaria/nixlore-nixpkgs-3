From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: packages require newer setuptools because of environment markers
Date: Sat, 23 Jan 2016 09:15:11 +0000
Message-ID: <12565.c174165144@nixpkgs.nixlore.dev>
In-Reply-To: <12565@nixpkgs.nixlore.dev>
References: <12565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12565#issuecomment-174165144
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptools 18.5 and 19.4 consistently break on Python 3.5 with:
```
Traceback (most recent call last):
  File "nix_run_setup.py", line 6, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 38, in <module>
    main()
  File "setup.py", line 34, in main
    zip_safe=False,
  File "/nix/store/xm2yjz479faibz2pmhl46asn46kwx9fb-python3-3.5.1/lib/python3.5/distutils/core.py", line 148, in setup
    dist.run_commands()
  File "/nix/store/xm2yjz479faibz2pmhl46asn46kwx9fb-python3-3.5.1/lib/python3.5/distutils/dist.py", line 955, in run_commands
    self.run_command(cmd)
  File "/nix/store/xm2yjz479faibz2pmhl46asn46kwx9fb-python3-3.5.1/lib/python3.5/distutils/dist.py", line 974, in run_command
    cmd_obj.run()
  File "/nix/store/s219nx333ahz7b1zyh2g7fc7ib7ahjr2-python3.5m-setuptools-19.4/lib/python3.5/site-packages/setuptools-19.4-py3.5.egg/setuptools/command/test.py", line 159, in run
  File "/nix/store/s219nx333ahz7b1zyh2g7fc7ib7ahjr2-python3.5m-setuptools-19.4/lib/python3.5/site-packages/setuptools-19.4-py3.5.egg/setuptools/command/test.py", line 140, in with_project_on_sys_path
  File "/nix/store/s219nx333ahz7b1zyh2g7fc7ib7ahjr2-python3.5m-setuptools-19.4/lib/python3.5/site-packages/setuptools-19.4-py3.5.egg/setuptools/command/test.py", line 180, in run_tests
  File "/nix/store/xm2yjz479faibz2pmhl46asn46kwx9fb-python3-3.5.1/lib/python3.5/unittest/main.py", line 93, in __init__
    self.parseArgs(argv)
  File "/nix/store/xm2yjz479faibz2pmhl46asn46kwx9fb-python3-3.5.1/lib/python3.5/unittest/main.py", line 123, in parseArgs
    self._do_discovery([])
  File "/nix/store/xm2yjz479faibz2pmhl46asn46kwx9fb-python3-3.5.1/lib/python3.5/unittest/main.py", line 228, in _do_discovery
    self.test = loader.discover(self.start, self.pattern, self.top)
  File "/nix/store/xm2yjz479faibz2pmhl46asn46kwx9fb-python3-3.5.1/lib/python3.5/unittest/loader.py", line 341, in discover
    tests = list(self._find_tests(start_dir, pattern))
  File "/nix/store/xm2yjz479faibz2pmhl46asn46kwx9fb-python3-3.5.1/lib/python3.5/unittest/loader.py", line 398, in _find_tests
    full_path, pattern, namespace)
  File "/nix/store/xm2yjz479faibz2pmhl46asn46kwx9fb-python3-3.5.1/lib/python3.5/unittest/loader.py", line 475, in _find_test_path
    tests = self.loadTestsFromModule(package, pattern=pattern)
  File "/nix/store/s219nx333ahz7b1zyh2g7fc7ib7ahjr2-python3.5m-setuptools-19.4/lib/python3.5/site-packages/setuptools-19.4-py3.5.egg/setuptools/command/test.py", line 38, in loadTestsFromModule
  File "/nix/store/xm2yjz479faibz2pmhl46asn46kwx9fb-python3-3.5.1/lib/python3.5/unittest/loader.py", line 190, in loadTestsFromName
    return self.loadTestsFromModule(obj)
  File "/nix/store/s219nx333ahz7b1zyh2g7fc7ib7ahjr2-python3.5m-setuptools-19.4/lib/python3.5/site-packages/setuptools-19.4-py3.5.egg/setuptools/command/test.py", line 24, in loadTestsFromModule
  File "/nix/store/xm2yjz479faibz2pmhl46asn46kwx9fb-python3-3.5.1/lib/python3.5/unittest/loader.py", line 120, in loadTestsFromModule
    for name in dir(module):
TypeError: py.test.__dict__ is not a dictionary
```
On Python 2.7 it works fine and I can install `ipython`. On Python 3.4 there is another error:
```
running egg_info
Traceback (most recent call last):
  File "nix_run_setup.py", line 6, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 38, in <module>
    main()
  File "setup.py", line 34, in main
    zip_safe=False,
  File "/nix/store/4fr5rgsizd5q72fr8lsixvb274awg6nk-python3-3.4.4/lib/python3.4/distutils/core.py", line 148, in setup
    dist.run_commands()
  File "/nix/store/4fr5rgsizd5q72fr8lsixvb274awg6nk-python3-3.4.4/lib/python3.4/distutils/dist.py", line 955, in run_commands
    self.run_command(cmd)
  File "/nix/store/4fr5rgsizd5q72fr8lsixvb274awg6nk-python3-3.4.4/lib/python3.4/distutils/dist.py", line 974, in run_command
    cmd_obj.run()
  File "/nix/store/2d08basc703f6vjpghdc3zj37jil42k9-python3.4m-setuptools-19.4/lib/python3.4/site-packages/setuptools-19.4-py3.4.egg/setuptools/command/test.py", line 159, in run
  File "/nix/store/2d08basc703f6vjpghdc3zj37jil42k9-python3.4m-setuptools-19.4/lib/python3.4/site-packages/setuptools-19.4-py3.4.egg/setuptools/command/test.py", line 140, in with_project_on_sys_path
  File "/nix/store/2d08basc703f6vjpghdc3zj37jil42k9-python3.4m-setuptools-19.4/lib/python3.4/site-packages/setuptools-19.4-py3.4.egg/setuptools/command/test.py", line 180, in run_tests
  File "/nix/store/4fr5rgsizd5q72fr8lsixvb274awg6nk-python3-3.4.4/lib/python3.4/unittest/main.py", line 92, in __init__
    self.parseArgs(argv)
  File "/nix/store/4fr5rgsizd5q72fr8lsixvb274awg6nk-python3-3.4.4/lib/python3.4/unittest/main.py", line 122, in parseArgs
    self._do_discovery([])
  File "/nix/store/4fr5rgsizd5q72fr8lsixvb274awg6nk-python3-3.4.4/lib/python3.4/unittest/main.py", line 225, in _do_discovery
    self.test = loader.discover(self.start, self.pattern, self.top)
  File "/nix/store/4fr5rgsizd5q72fr8lsixvb274awg6nk-python3-3.4.4/lib/python3.4/unittest/loader.py", line 275, in discover
    tests = list(self._find_tests(start_dir, pattern))
  File "/nix/store/4fr5rgsizd5q72fr8lsixvb274awg6nk-python3-3.4.4/lib/python3.4/unittest/loader.py", line 360, in _find_tests
    namespace=namespace)
  File "/nix/store/4fr5rgsizd5q72fr8lsixvb274awg6nk-python3-3.4.4/lib/python3.4/unittest/loader.py", line 329, in _find_tests
    mod_file = os.path.abspath(getattr(module, '__file__', full_path))
  File "/nix/store/4fr5rgsizd5q72fr8lsixvb274awg6nk-python3-3.4.4/lib/python3.4/posixpath.py", line 357, in abspath
    if not isabs(path):
  File "/nix/store/4fr5rgsizd5q72fr8lsixvb274awg6nk-python3-3.4.4/lib/python3.4/posixpath.py", line 63, in isabs
    return s.startswith(sep)
AttributeError: 'NoneType' object has no attribute 'startswith'
```
