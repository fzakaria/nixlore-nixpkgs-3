From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failing tests for go-1.11 on i686-linux
Date: Sat, 15 Sep 2018 16:30:05 +0000
Message-ID: <46705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46705
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The build of go-1.11 on i686-linux is failing because one of the tests does not pass. We can see that happening on Hydra, for example:

https://hydra.nixos.org/build/80999166/nixlog/12

This issue has already been reported to go and is happening on some Debian 386 builds as well. For reference: https://github.com/golang/go/issues/25628

Note that there are multiple tests failing due to this error. So this issue is related to #45960.

### Steps to reproduce

```
nix-build -A go . --argstr system i686-linux
```

Results in:

```
--- FAIL: TestExtraFiles (0.08s)
    exec_test.go:607: Run: exit status 1; stdout "leaked parent file. fd = 44; want 43\n", stderr ""
FAIL
FAIL    os/exec 1.636s
```

Note that x86_64 does pass the tests.

A possible workaround for the moment is disabling checks for the go package for i686.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46705
