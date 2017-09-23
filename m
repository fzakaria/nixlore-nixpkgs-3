From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bcolz init at 1.1.2
Date: Sat, 23 Sep 2017 07:03:32 +0000
Message-ID: <29627.c331615930@nixpkgs.nixlore.dev>
In-Reply-To: <29627@nixpkgs.nixlore.dev>
References: <29627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29627#issuecomment-331615930
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A python3.pkgs.bcolz
these derivations will be built:
  /nix/store/v21c4vg3l2xdxgng7nbi9vkc35cxx4sh-python3.6-bcolz-1.1.2.drv
building path(s) '/nix/store/8r3gnr1y7fhpdgrhzyjlvg66ifcs81kq-python3.6-bcolz-1.1.2'
building '/nix/store/v21c4vg3l2xdxgng7nbi9vkc35cxx4sh-python3.6-bcolz-1.1.2.drv'...
unpacking sources
unpacking source archive /nix/store/qdl77bwvb2ryzcxgdqprxwr6k2ra4vqi-bcolz-1.1.2.tar.gz
source root is bcolz-1.1.2
/nix/store/j1ly0zzpnzb8y8ry6k4vi4prk8vwq233-set-source-date-epoch-to-latest.sh: line 7: warning: command substitution: ignored null byte in input
setting SOURCE_DATE_EPOCH to timestamp 1486026331 of file bcolz-1.1.2/setup.cfg
patching sources
configuring
building
Download error on https://pypi.python.org/simple/setuptools-scm/: [Errno -2] Name or service not known -- Some packages may not be found!
Couldn't find index page for 'setuptools-scm' (maybe misspelled?)
Download error on https://pypi.python.org/simple/: [Errno -2] Name or service not known -- Some packages may not be found!
No local packages or working download links found for setuptools-scm>1.5.4
SSE2 detected
AVX2 detected
Traceback (most recent call last):
  File "nix_run_setup.py", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 234, in <module>
    cmdclass=LazyCommandClass(),
  File "/nix/store/9y5qyjs1s155vnwlxprg626xp19bfvv6-python3-3.6.2/lib/python3.6/distutils/core.py", line 108, in setup
    _setup_distribution = dist = klass(attrs)
  File "/nix/store/xdas067jb01m1lwf5pmnxgmsi92jg926-python3.6-bootstrapped-pip-9.0.1/lib/python3.6/site-packages/setuptools/dist.py", line 335, in __init__
    self.fetch_build_eggs(attrs['setup_requires'])
  File "/nix/store/xdas067jb01m1lwf5pmnxgmsi92jg926-python3.6-bootstrapped-pip-9.0.1/lib/python3.6/site-packages/setuptools/dist.py", line 456, in fetch_build_eggs
    replace_conflicting=True,
  File "/nix/store/xdas067jb01m1lwf5pmnxgmsi92jg926-python3.6-bootstrapped-pip-9.0.1/lib/python3.6/site-packages/pkg_resources/__init__.py", line 863, in resolve
    replace_conflicting=replace_conflicting
  File "/nix/store/xdas067jb01m1lwf5pmnxgmsi92jg926-python3.6-bootstrapped-pip-9.0.1/lib/python3.6/site-packages/pkg_resources/__init__.py", line 1141, in best_match
    return self.obtain(req, installer)
  File "/nix/store/xdas067jb01m1lwf5pmnxgmsi92jg926-python3.6-bootstrapped-pip-9.0.1/lib/python3.6/site-packages/pkg_resources/__init__.py", line 1153, in obtain
    return installer(requirement)
  File "/nix/store/xdas067jb01m1lwf5pmnxgmsi92jg926-python3.6-bootstrapped-pip-9.0.1/lib/python3.6/site-packages/setuptools/dist.py", line 522, in fetch_build_egg
    return cmd.easy_install(req)
  File "/nix/store/xdas067jb01m1lwf5pmnxgmsi92jg926-python3.6-bootstrapped-pip-9.0.1/lib/python3.6/site-packages/setuptools/command/easy_install.py", line 666, in easy_install
    raise DistutilsError(msg)
distutils.errors.DistutilsError: Could not find suitable distribution for Requirement.parse('setuptools-scm>1.5.4')
builder for '/nix/store/v21c4vg3l2xdxgng7nbi9vkc35cxx4sh-python3.6-bcolz-1.1.2.drv' failed with exit code 1
error: build of '/nix/store/v21c4vg3l2xdxgng7nbi9vkc35cxx4sh-python3.6-bcolz-1.1.2.drv' failed
```
Please test with sandboxing.
