From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.argparse was blocking 16.09 channel update
Date: Sun, 12 Feb 2017 09:01:21 +0000
Message-ID: <22697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22697
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Python 2 package `argparse` has been blocking channel updates of 16.09 for quite some time it seems. I cannot reproduce the failure locally.

### Steps to reproduce
```
$ nix-build -A pythonPackages.argparse  https://github.com/NixOS/nixpkgs/archive/release-17.03.tar.gz
```
```
unpacking sources
unpacking source archive /nix/store/v9c3wqwkssvafncqwry8ghmvdvpnshzf-argparse-1.4.0.tar.gz
source root is argparse-1.4.0
setting SOURCE_DATE_EPOCH to timestamp 1442089334 of file argparse-1.4.0/setup.cfg
patching sources
configuring
building
Traceback (most recent call last):
  File "nix_run_setup.py", line 3, in <module>
    import setuptools
  File "/nix/store/zl2zaz6k6caq4ybc57fywh8691acrhy1-python2.7-bootstrapped-pip-8.1.2/lib/python2.7/site-packages/setuptools/__init__.py", line 11, in <module>
    from setuptools.extern.six.moves import filterfalse, map
  File "/nix/store/zl2zaz6k6caq4ybc57fywh8691acrhy1-python2.7-bootstrapped-pip-8.1.2/lib/python2.7/site-packages/setuptools/extern/__init__.py", line 1, in <module>
    from pkg_resources.extern import VendorImporter
  File "/nix/store/zl2zaz6k6caq4ybc57fywh8691acrhy1-python2.7-bootstrapped-pip-8.1.2/lib/python2.7/site-packages/pkg_resources/__init__.py", line 35, in <module>
    import email.parser
  File "/nix/store/hm23w22w20lwgik2lmxzv02n1qys2rhz-python-2.7.13/lib/python2.7/email/parser.py", line 12, in <module>
    from email.feedparser import FeedParser
  File "/nix/store/hm23w22w20lwgik2lmxzv02n1qys2rhz-python-2.7.13/lib/python2.7/email/feedparser.py", line 27, in <module>
    from email import message
  File "/nix/store/hm23w22w20lwgik2lmxzv02n1qys2rhz-python-2.7.13/lib/python2.7/email/message.py", line 16, in <module>
    import email.charset
  File "/nix/store/hm23w22w20lwgik2lmxzv02n1qys2rhz-python-2.7.13/lib/python2.7/email/charset.py", line 13, in <module>
    import email.base64mime
  File "/nix/store/hm23w22w20lwgik2lmxzv02n1qys2rhz-python-2.7.13/lib/python2.7/email/base64mime.py", line 40, in <module>
    from email.utils import fix_eols
  File "/nix/store/hm23w22w20lwgik2lmxzv02n1qys2rhz-python-2.7.13/lib/python2.7/email/utils.py", line 27, in <module>
    import random
  File "/nix/store/hm23w22w20lwgik2lmxzv02n1qys2rhz-python-2.7.13/lib/python2.7/random.py", line 885, in <module>
    _inst = Random()
  File "/nix/store/hm23w22w20lwgik2lmxzv02n1qys2rhz-python-2.7.13/lib/python2.7/random.py", line 97, in __init__
    self.seed(x)
  File "/nix/store/hm23w22w20lwgik2lmxzv02n1qys2rhz-python-2.7.13/lib/python2.7/random.py", line 113, in seed
    a = long(_hexlify(_urandom(2500)), 16)
OSError: [Errno 38] Function not implemented

builder for ‘/nix/store/98a4ddvjqm6xwihdmmr2j8dk1rq72hcy-python2.7-argparse-1.4.0.drv’ failed with exit code 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22697
