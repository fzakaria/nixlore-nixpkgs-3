From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mautrix-telegram is broken on master
Date: Fri, 25 Oct 2019 18:15:45 +0000
Message-ID: <71996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71996
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `mautrix-telegram` package is broken on master/nixos-unstable because a test fails.
It builds and works fine on the release-19.09 branch otherwise.
```
============================= test session starts ==============================
platform linux -- Python 3.7.5, pytest-5.2.1, py-1.8.0, pluggy-0.13.0
rootdir: /build/mautrix-telegram-0.6.1
plugins: mock-1.10.4, asyncio-0.10.0
collected 0 items / 1 errors

==================================== ERRORS ====================================
_______________ ERROR collecting tests/commands/test_handler.py ________________
/nix/store/8jf9wwd9gc0h4hzfsslqav9nz7sfk5zx-python3.7-pytest-5.2.1/lib/python3.7/site-packages/_pytest/python.py:501: in _importtestmodule
    mod = self.fspath.pyimport(ensuresyspath=importmode)
/nix/store/c754aavnyqv1kpns5i4ylv2wrb9n0plq-python3.7-py-1.8.0/lib/python3.7/site-packages/py/_path/local.py:701: in pyimport
    __import__(modname)
<frozen importlib._bootstrap>:983: in _find_and_load
    ???
<frozen importlib._bootstrap>:967: in _find_and_load_unlocked
    ???
<frozen importlib._bootstrap>:677: in _load_unlocked
    ???
/nix/store/8jf9wwd9gc0h4hzfsslqav9nz7sfk5zx-python3.7-pytest-5.2.1/lib/python3.7/site-packages/_pytest/assertion/rewrite.py:142: in exec_module
    exec(co, module.__dict__)
tests/commands/test_handler.py:8: in <module>
    import mautrix_telegram.commands.handler
mautrix_telegram/commands/__init__.py:1: in <module>
    from .handler import (command_handler, command_handlers as _command_handlers,
E     File "/build/mautrix-telegram-0.6.1/mautrix_telegram/commands/handler.py", line 0
E   SyntaxError: unknown encoding: future_fstrings
!!!!!!!!!!!!!!!!!!! Interrupted: 1 errors during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.20s ===============================
builder for '/nix/store/smx2rvc3lhi19iib828fwq690ljmmigl-python3.7-mautrix-telegram-0.6.1.drv' failed with exit code 2
error: build of '/nix/store/smx2rvc3lhi19iib828fwq690ljmmigl-python3.7-mautrix-telegram-0.6.1.drv' failed
```
CC package maintainers: @nyanloutre @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71996
