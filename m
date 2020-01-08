From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python 3.7 pycurl build failing in latest unstable
Date: Wed, 08 Jan 2020 10:30:43 +0000
Message-ID: <77304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77304
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Python 3.7 pycurl is failing to build in the latest nix unstable

**To Reproduce**
Steps to reproduce the behavior:
1. Build python3.7-pycurl-7.43.0.3.drv
2. Build fails with an assertion failure in the test, i.e. 
 ```
 E       AssertionError: assert -1 >= 0

 tests/multi_timer_test.py:79: AssertionError
 ```

**Expected behavior**
The build works without issues

**Build Log**
https://gist.github.com/mdedetrich/9029f67393b104ba7fed465e4796ac4a

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.6, NixOS, 20.03pre206632.b0bbacb5213 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre208261.9beb0d1ac2e, nixpkgs-unstable-20.03pre207249.7e8454fb856"`
 - channels(mdedetrich): `"nixpkgs-20.03pre207249.7e8454fb856"`
 - nixpkgs: `/home/mdedetrich/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
attribute: python3.7-pycurl
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77304
