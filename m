From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-module docutils broken
Date: Sun, 25 Nov 2018 09:40:56 +0000
Message-ID: <51019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51019
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
builder for '/nix/store/0b6g5pa8qmcp5vxn2bip3ca6sji12zax-python3.7-docutils-0.14.drv' failed with exit code 1; last 10 log lines:
      module = import_module(mod)
    File "/private/tmp/nix-build-python3.7-docutils-0.14.drv-0/docutils-0.14/test3/package_unittest.py", line 132, in import_module
      mod = __import__(name)
    File "/private/tmp/nix-build-python3.7-docutils-0.14.drv-0/docutils-0.14/test3/test_command_line.py", line 19, in <module>
      locale_encoding = locale.getlocale()[1] or locale.getdefaultlocale()[1]
    File "/nix/store/ky86n177vy9h4vi62vjzsv96b4pywiwv-python3-3.7.1/lib/python3.7/locale.py", line 587, in getlocale
      return _parse_localename(localename)
    File "/nix/store/ky86n177vy9h4vi62vjzsv96b4pywiwv-python3-3.7.1/lib/python3.7/locale.py", line 495, in _parse_localename
      raise ValueError('unknown locale: %s' % localename)
  ValueError: unknown locale: UTF-8
```
cc @garbas @AndersonTorres

### Steps to reproduce

## Technical details
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.0.0, macOS 10.14`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixpkgs-18.09pre149107.3878342ef02"`
 - nixpkgs: `/Users/usename/path/to/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51019
