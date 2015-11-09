From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: lxml: 3.3.6 -> 3.4.4
Date: Mon, 09 Nov 2015 09:55:43 +0000
Message-ID: <10913.c155014713@nixpkgs.nixlore.dev>
In-Reply-To: <10913@nixpkgs.nixlore.dev>
References: <10913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10913#issuecomment-155014713
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, travis fails (with unrelated):
```
Traceback (most recent call last):
  File "<builtin>/app_main.py", line 75, in run_toplevel
  File "./testr", line 23, in <module>
    from testrepository.commands import run_argv
  File "/tmp/nix-build-pypy2.6-testrepository-0.0.20.drv-0/testrepository-0.0.20/testrepository/commands/__init__.py", line 43, in <module>
    from testrepository.repository import file
  File "/tmp/nix-build-pypy2.6-testrepository-0.0.20.drv-0/testrepository-0.0.20/testrepository/repository/file.py", line 19, in <module>
    import anydbm as dbm
  File "/nix/store/4ksl0vmdbvszl9x5bzsmlrbr9cy0xdy9-pypy-2.6.0/pypy-c/lib-python/2.7/anydbm.py", line 45, in <module>
    _mod = __import__(_name)
  File "/nix/store/4ksl0vmdbvszl9x5bzsmlrbr9cy0xdy9-pypy-2.6.0/pypy-c/lib_pypy/dbm.py", line 135, in <module>
    lib = CDLL(libpath) # Linux
  File "/nix/store/4ksl0vmdbvszl9x5bzsmlrbr9cy0xdy9-pypy-2.6.0/pypy-c/lib-python/2.7/ctypes/__init__.py", line 367, in __init__
    self._handle = _ffi.CDLL(name, mode)
OSError: Cannot load library libdb-5.3.so: libdb-5.3.so: cannot open shared object file: No such file or directory
```
