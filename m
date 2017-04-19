From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python tox completelxy broken due to not using an environment to build it
Date: Wed, 19 Apr 2017 17:45:18 +0000
Message-ID: <25026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25026
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ tox -e linting
GLOB sdist-make: /home/ronny/Projects/pytest-dev/pytest/setup.py
ERROR: invocation failed (exit code 1), logfile: /home/ronny/Projects/pytest-dev/pytest/.tox/log/tox-0.log
ERROR: actionid: tox
msg: packaging
cmdargs: ['/nix/store/a0h4m7dc1p2rjsfllrcfa1cdnxfjfj30-python-2.7.13/bin/python2.7', local('/home/ronny/Projects/pytest-dev/pytest/setup.py'), 'sdist', '--formats=zip', '--dist-dir', local('/home/ronny/Projects/pytest-dev/pytest/.tox/dist')]
env: None

Traceback (most recent call last):
  File "setup.py", line 2, in <module>
    import setuptools
ImportError: No module named setuptools

ERROR: FAIL could not package project - v = InvocationError('/nix/store/a0h4m7dc1p2rjsfllrcfa1cdnxfjfj30-python-2.7.13/bin/python2.7 /home/ronny/Projects/pytest-dev/pytest/setup.py sdist --formats=zip --dist-dir /home/ronny/Projects/pytest-dev/pytest/.tox/dist (see /home/ronny/Projects/pytest-dev/pytest/.tox/log/tox-0.log)', 1)
```
### Steps to reproduce

## Technical details
```
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.09pre105622.f0fac3b578"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25026
