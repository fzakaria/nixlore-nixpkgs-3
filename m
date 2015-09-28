From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python27: ensure multiprocessing being built with darwin sandbox
Date: Mon, 28 Sep 2015 07:33:38 +0000
Message-ID: <10111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10111
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would fix #10092

Without this, when python is built with chroot enabled on darwin with stdenvDarwinPure, python is built without multiuprocessing support, because configure fails to test platform semaphore support, effectively resulting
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
This enforces the required configure flag to always build multiprocessing on darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10111
base-commit: 7cef1a4150a799d5a4ca3f1c42d0ac8d55fed1f9
