From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Whisper failing with mock missing error
Date: Mon, 03 Dec 2018 22:38:44 +0000
Message-ID: <51484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51484
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We use graphite and the whisper storage system it depends on was upgraded in Nixpkgs from 1.1.3 to 1.1.4 which added a dependency on mock. This appears to have not been added so our builds fail with:
```
running build_ext
test_whisper (unittest.loader.ModuleImportFailure) ... ERROR

======================================================================
ERROR: test_whisper (unittest.loader.ModuleImportFailure)
----------------------------------------------------------------------
ImportError: Failed to import test module: test_whisper
Traceback (most recent call last):
  File "/nix/store/irrwwhym6v41phf2707jb8nccf6jzai3-python-2.7.15/lib/python2.7/unittest/loader.py", line 254, in _find_tests
    module = self._get_module_from_name(name)
  File "/nix/store/irrwwhym6v41phf2707jb8nccf6jzai3-python-2.7.15/lib/python2.7/unittest/loader.py", line 232, in _get_module_from_name
    __import__(name)
  File "/tmp/nix-build-python2.7-whisper-1.1.4.drv-0/whisper-1.1.4/test_whisper.py", line 17, in <module>
    from mock import patch, mock_open
ImportError: No module named mock
```
### Steps to reproduce

Try and use the Graphite service with the whisper backend(default).

## Technical details

This was tested on: nixpkgs @ 7ae2ba173f3938170778d1a913e415e2ff78c9e6

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51484
