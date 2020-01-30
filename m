From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python27Packages.sqlmap: 1.3.12 -> 1.4
Date: Thu, 30 Jan 2020 11:41:48 +0000
Message-ID: <78836.r350761104@nixpkgs.nixlore.dev>
In-Reply-To: <78836@nixpkgs.nixlore.dev>
References: <78836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78836#pullrequestreview-350761104
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fails with this error when run:
```
Traceback (most recent call last):
  File "/nix/store/pngmk1pn5fp52bynm73c6ysn4d9ms0am-python3.7-sqlmap-1.4/lib/python3.7/site-packages/sqlmap/thirdparty/magic/magic.py", line 115, in <module>
    libmagic = ctypes.CDLL(dll)
  File "/nix/store/aw85aijllnc5spk2fqbivygrhx6x7411-python3-3.7.6/lib/python3.7/ctypes/__init__.py", line 364, in __init__
    self._handle = _dlopen(self._name, mode)
OSError: libmagic.so.1: cannot open shared object file: No such file or directory

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/pngmk1pn5fp52bynm73c6ysn4d9ms0am-python3.7-sqlmap-1.4/bin/.sqlmap-wrapped", line 6, in <module>
    from sqlmap.sqlmap import main
  File "/nix/store/pngmk1pn5fp52bynm73c6ysn4d9ms0am-python3.7-sqlmap-1.4/lib/python3.7/site-packages/sqlmap/sqlmap.py", line 44, in <module>
    from lib.core.common import banner
  File "/nix/store/pngmk1pn5fp52bynm73c6ysn4d9ms0am-python3.7-sqlmap-1.4/lib/python3.7/site-packages/sqlmap/lib/core/common.py", line 189, in <module>
    from thirdparty.magic import magic
  File "/nix/store/pngmk1pn5fp52bynm73c6ysn4d9ms0am-python3.7-sqlmap-1.4/lib/python3.7/site-packages/sqlmap/thirdparty/magic/magic.py", line 116, in <module>
    except WindowsError:
NameError: name 'WindowsError' is not defined
```
