From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clashes between Python 2 and Python 3 packages in `nix-shell`
Date: Sun, 17 Sep 2017 13:27:00 +0000
Message-ID: <29496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29496
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've a development environment that uses `nix-shell` to get some Python 2 dependencies (e.g. Sphinx). It seems that in NixOS this creates conflicts with locally installed Python 3 packages, when run inside the `nix-shell`.

### Steps to reproduce
```
nix-env -i trash-cli # this is a python3 program
git clone https://github.com/arximboldi/immer.git
cd immer
nix-shell # brings in some Python 2 stuff
trash
```
Then the output is:
```
Error processing line 1 of
/nix/store/5scv7wlnl209jrhq7ahmvs99k55wzmrh-python2.7-sphinxcontrib-websupport-1.0.1/lib/python2.7/site-packages/sphinxcontrib_websupport-1.0.1-py2.7-nspkg.pth:

Failed to import the site module
Traceback (most recent call last):
  File "/nix/store/1cmq5nwr6gp51jp1bsq647sqcb3dc3zy-python3-3.5.3/lib/python3.5/site.py",
line 167, in addpackage
    exec(line)
  File "<string>", line 1, in <module>
  File "/nix/store/1cmq5nwr6gp51jp1bsq647sqcb3dc3zy-python3-3.5.3/lib/python3.5/types.py",
line 166, in <module>
    import functools as _functools
  File "/nix/store/1cmq5nwr6gp51jp1bsq647sqcb3dc3zy-python3-3.5.3/lib/python3.5/functools.py",
line 21, in <module>
    from collections import namedtuple
  File "/nix/store/1cmq5nwr6gp51jp1bsq647sqcb3dc3zy-python3-3.5.3/lib/python3.5/collections/__init__.py",
line 32, in <module>
    from reprlib import recursive_repr as _recursive_repr
  File "/nix/store/n6g285lkxg751113wdyx4ydvz4f87jzj-python2.7-future-0.15.2/lib/python2.7/site-packages/reprlib/__init__.py",
line 7, in <module>
    raise ImportError('This package should not be accessible on Python 3. '
ImportError: This package should not be accessible on Python 3. Either
you are trying to run from the python-future src folder or your
installation of python-future is corrupted.

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/1izxyl3ymd25pqb0ql6bzwjavl5qw1zx-python2.7-setuptools-30.2.0/lib/python2.7/site-packages/site.py",
line 73, in <module>
    __boot()
  File "/nix/store/1izxyl3ymd25pqb0ql6bzwjavl5qw1zx-python2.7-setuptools-30.2.0/lib/python2.7/site-packages/site.py",
line 47, in __boot
    addsitedir(item)
  File "/nix/store/1cmq5nwr6gp51jp1bsq647sqcb3dc3zy-python3-3.5.3/lib/python3.5/site.py",
line 206, in addsitedir
    addpackage(sitedir, name, known_paths)
  File "/nix/store/1cmq5nwr6gp51jp1bsq647sqcb3dc3zy-python3-3.5.3/lib/python3.5/site.py",
line 177, in addpackage
    import traceback
  File "/nix/store/1cmq5nwr6gp51jp1bsq647sqcb3dc3zy-python3-3.5.3/lib/python3.5/traceback.py",
line 3, in <module>
    import collections
  File "/nix/store/1cmq5nwr6gp51jp1bsq647sqcb3dc3zy-python3-3.5.3/lib/python3.5/collections/__init__.py",
line 32, in <module>
    from reprlib import recursive_repr as _recursive_repr
  File "/nix/store/n6g285lkxg751113wdyx4ydvz4f87jzj-python2.7-future-0.15.2/lib/python2.7/site-packages/reprlib/__init__.py",
line 7, in <module>
    raise ImportError('This package should not be accessible on Python 3. '
ImportError: This package should not be accessible on Python 3. Either
you are trying to run from the python-future src folder or your
installation of python-future is corrupted.
```
I suspect it is because of how `nix-shell` is manipulating the `PYTHONPATH`. Any workaround would be welcome, thanks!

## Technical details
```
nixos-version 17.03.1825.df7e518568 (Gorilla)
nix-env (Nix) 1.11.14 
nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgs 
Version "17.03.1825.df7e518568" 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29496
