From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: python multiprocessing broken with sandboxed build
Date: Sun, 27 Sep 2015 13:44:31 +0000
Message-ID: <10092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10092
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on Darwin (OSX 10.10.5) with stdenvDarwinPure and using sandboxed (chroot = true) build for everything to avoid random impurity issues here and there. One of the side-effects seem to be that my Python multiprocessing module is partly broken. E.g. https://github.com/NixOS/nixpkgs/issues/10091 and
```
>>> import multiprocessing
>>> multiprocessing.RLock()
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/nr4yvydamabs72m4yzr8xzjniqfk9vjj-python-2.7.10/lib/python2.7/multiprocessing/__init__.py", line 182, in RLock
    from multiprocessing.synchronize import RLock
  File "/nix/store/nr4yvydamabs72m4yzr8xzjniqfk9vjj-python-2.7.10/lib/python2.7/multiprocessing/synchronize.py", line 59, in <module>
    " function, see issue 3770.")
ImportError: This platform lacks a functioning sem_open implementation, therefore, the required synchronization primitives needed will not function, see issue 3770.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10092
