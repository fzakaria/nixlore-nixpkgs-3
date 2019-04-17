From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.7-docutils: build fix on darwin
Date: Wed, 17 Apr 2019 04:48:43 +0000
Message-ID: <59758.c483935677@nixpkgs.nixlore.dev>
In-Reply-To: <59758@nixpkgs.nixlore.dev>
References: <59758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59758#issuecomment-483935677
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Notes**

Before:
```
$ nix-channel --list
nixpkgs-19.03-darwin https://nixos.org/channels/nixpkgs-19.03-darwin

$ cat ~/.nix-defexpr/channels/nixpkgs-19.03-darwin/.git-revision 
447923f2c65d9bef54dd3e8e5bb2a1760e1df5f6

$ nix-env -i python3.7-docutils

# snip

running install tests
Traceback (most recent call last):
  File "test3/alltests.py", line 80, in <module>
    suite = suite()
  File "test3/alltests.py", line 69, in suite
    'test_', packages=1)
  File "/private/tmp/nix-build-python3.7-docutils-0.14.drv-0/docutils-0.14/test3/package_unittest.py", line 101, in loadTestModules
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
builder for '/nix/store/0b6g5pa8qmcp5vxn2bip3ca6sji12zax-python3.7-docutils-0.14.drv' failed with exit code 1
error: build of '/nix/store/0b6g5pa8qmcp5vxn2bip3ca6sji12zax-python3.7-docutils-0.14.drv' failed
```
Googling found this page:
https://coderwall.com/p/-k_93g/mac-os-x-valueerror-unknown-locale-utf-8-in-python
which implied that `LC_ALL` also needed to be set.
```
# Use this change locally
$ NIXPKGS="/path/to/local/branch"
$ nix-env -i python3.7-docutils -f $NIXPKGS

# Snip
running install tests
Testing Docutils 0.14 with Python 3.7.3 on 2019-04-17 at 04:30:37
OS: Darwin 18.2.0 Darwin Kernel Version 18.2.0: Thu Dec 20 20:46:53 PST 2018; root:xnu-4903.241.1~1/RELEASE_X86_64 (darwin, Darwin-18.2.0-x86_64-i386-64bit)
Working directory: /private/tmp/nix-build-python3.7-docutils-0.14.drv-0/docutils-0.14/test3
Docutils package: /private/tmp/nix-build-python3.7-docutils-0.14.drv-0/docutils-0.14/build/lib/docutils
Ran 1337 tests in 8.079s

OK

# Success!
```
