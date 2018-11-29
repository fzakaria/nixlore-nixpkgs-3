From: "sphaugh" <sphaugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vdirsyncer fails checks with python 3.7
Date: Thu, 29 Nov 2018 18:27:30 +0000
Message-ID: <51241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51241
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
sean@loefah ~/d/nixpkgs> nix build -f . vdirsyncer                                                                                                                                     master
builder for '/nix/store/2jbjx8g3jh57c8a7hsbc8bmy23ivaqn5-vdirsyncer-0.17.0a3.drv' failed with exit code 2; last 10 log lines:
  running install tests
  echo > codecov.sh
  py.test  tests/unit/
  ImportError while loading conftest '/tmp/nix-build-vdirsyncer-0.17.0a3.drv-0/vdirsyncer-0.17.0a3/tests/conftest.py'.
  tests/conftest.py:30: in <module>
      settings.suppress_health_check = [HealthCheck.too_slow]
  /nix/store/lpfwfnhd3h73c6mga4f2mrafsnxj1g7z-python3.7-hypothesis-3.79.3/lib/python3.7/site-packages/hypothesis/_settings.py:128: in __setattr__
      'to decorate your test instead.' % (name, value)
  E   AttributeError: Cannot assign hypothesis.settings.suppress_health_check=[HealthCheck.too_slow] - the settings class is immutable.  You can change the global default settings with settings.load_profile, or use @settings(...) to decorate your test instead.
  make: *** [Makefile:70: unit-test] Error 4
[0 built (1 failed)]
error: build of '/nix/store/2jbjx8g3jh57c8a7hsbc8bmy23ivaqn5-vdirsyncer-0.17.0a3.drv' failed
```
### Steps to reproduce

Build `vdirsyncer` with 735fad9371e29858609e059e36bdb26fb39ce3ce.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.65-gentoo, Gentoo, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixpkgs-19.03pre153700.2255fce7807"`
 - channels(sean): `"nixpkgs-19.03pre160749.3a393eecafb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51241
