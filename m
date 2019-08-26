From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.uvloop: build failure
Date: Mon, 26 Aug 2019 11:20:59 +0000
Message-ID: <67492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67492
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I just updated to the latest master commit and now uvloop fails to build:
```
$ nix-build '<nixpkgs>' --no-build-output -A python3Packages.uvloop
these derivations will be built:
  /nix/store/rqpsvzbwhi7bxp85xlc7rfj0vimvgk9p-python3.7-uvloop-0.12.2.drv
building '/nix/store/rqpsvzbwhi7bxp85xlc7rfj0vimvgk9p-python3.7-uvloop-0.12.2.drv'...
builder for '/nix/store/rqpsvzbwhi7bxp85xlc7rfj0vimvgk9p-python3.7-uvloop-0.12.2.drv' failed with exit code 1; last 10 log lines:
    File "uvloop/loop.pyx", line 1449, in uvloop.loop.Loop.run_until_complete
      raise RuntimeError('Event loop stopped before Future completed.')
  RuntimeError: Event loop stopped before Future completed.
  
  ----------------------------------------------------------------------
  Ran 477 tests in 124.617s
  
  FAILED (errors=2, skipped=26)
  Test failed: <unittest.runner.TextTestResult run=477 errors=2 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=477 errors=2 failures=0>
error: build of '/nix/store/rqpsvzbwhi7bxp85xlc7rfj0vimvgk9p-python3.7-uvloop-0.12.2.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. `$ nix-build '<nixpkgs>' --no-build-output -A python3Packages.uvloop`

**Expected behavior**
The build should be working.

**Additional context**
Just noticed this when I tried to build `python3Packages.sanic` from master which was working last time I updated.

**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m                                                                                 (3m28s)[100]
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.9, NixOS, 19.09.git.d42ae527190 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-18.09.2574.a7e559a5504"`
 - nixpkgs: `/home/terje.larsen/src/github.com/terlar/nix-config/nixpkgs`
```
Maintainer information:
```yaml
module: python3Packages.sanic
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67492
