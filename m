From: "reckbo" <reckbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python2.7-joblib-0.9.4 test fails on darwin
Date: Thu, 30 Jun 2016 00:37:18 +0000
Message-ID: <16611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16611
X-GitHub-Login: reckbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to install joblib for python 2.7 on a Mac, but the threading and multiprocessing tests fail.

```
======================================================================
ERROR: joblib.test.test_parallel.test_dispatch_multiprocessing('multiprocessing',)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/frs7yp6ggv972r8784zyvxlf2nwbf9fx-python2.7-nose-1.3.7/lib/python2.7/site-packages/nose/case.py", line 197, in runTest
    self.test(*self.arg)
  File "/private/var/folders/v8/gwfh1xg96bxdw1pwwdv0k1r80000gn/T/nix-build-python2.7-joblib-0.9.4.drv-0/joblib-0.9.4/joblib/test/test_parallel.py", line 354, in check_dispatch_multiprocessing
    manager = mp.Manager()
  File "/nix/store/d3bfgbmvfghl0ii24rz7qawavzssi0cj-python-2.7.11/lib/python2.7/multiprocessing/__init__.py", line 99, in Manager
    m.start()
  File "/nix/store/d3bfgbmvfghl0ii24rz7qawavzssi0cj-python-2.7.11/lib/python2.7/multiprocessing/managers.py", line 528, in start
    self._address = reader.recv()
EOFError
```
### Steps to reproduce

```
nix-env -i python2.7-joblib-0.9.4
```
## Technical details
- System: Darwin Kernel Version 13.4.0
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre83147.df89584"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16611
