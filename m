From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.fido2 doesn't build
Date: Sun, 01 Dec 2019 21:53:54 +0000
Message-ID: <74805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74805
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since the commit https://github.com/NixOS/nixpkgs/commit/a8d207c605e4eeb37869c835f75fa5401e9e30fa this package does not build. It fails with the following output:
```
$ nix-build --no-build-output -A python3Packages.fido2
these derivations will be built:
  /nix/store/gf3idshzggbpz0r1jxg9bg75nmzn6wkd-python3.7-fido2-0.7.3.drv
building '/nix/store/gf3idshzggbpz0r1jxg9bg75nmzn6wkd-python3.7-fido2-0.7.3.drv'...
builder for '/nix/store/gf3idshzggbpz0r1jxg9bg75nmzn6wkd-python3.7-fido2-0.7.3.drv' failed with exit code 1; last 10 log lines:
  Traceback (most recent call last):
    File "nix_run_setup", line 8, in <module>
      exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
    File "setup.py", line 33, in <module>
      if StrictVersion(__version__) < StrictVersion("20.2"):
    File "/nix/store/drr8qcgiccfc5by09r5zc30flgwh1mbx-python3-3.7.5/lib/python3.7/distutils/version.py", line 40, in __init__
      self.parse(vstring)
    File "/nix/store/drr8qcgiccfc5by09r5zc30flgwh1mbx-python3-3.7.5/lib/python3.7/distutils/version.py", line 137, in parse
      raise ValueError("invalid version number '%s'" % vstring)
  ValueError: invalid version number '41.6.0.post20191122'
error: build of '/nix/store/gf3idshzggbpz0r1jxg9bg75nmzn6wkd-python3.7-fido2-0.7.3.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build --no-build-output -A python3Packages.fido2`

**Expected behavior**
Package should be building without errors.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.1, NixOS, 20.03.git.bc25302560a (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-18.09.2574.a7e559a5504"`
 - nixpkgs: 83c24adfca6

Maintainer information:
```yaml
attribute:
- python3Packages.fido2
- yubikey-manager
- python3Packages.solo-python
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74805
