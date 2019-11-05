From: "siscia" <siscia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: p11-kit does not pass the tests
Date: Tue, 05 Nov 2019 15:49:50 +0000
Message-ID: <72838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72838
X-GitHub-Login: siscia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
p11-kit does not pass all test and does not install

**To Reproduce**

```
nix-env -iA nixpkgs-unstable.p11-kit
```

**Expected behavior**

It should compile, successfully test, and then install p11-kit

**Additional context**
I am running nix in a different base path, so it is not `/nix/...` but it is something like `/cvmfs/.../nix/...`

These are the test that are not passing:

```
...
PASS: test-filter 1 /filter/test_allowed
PASS: test-filter 2 /filter/test_denied
PASS: test-filter 3 /filter/test_write_protected
ERROR: test-compat - missing test plan
PASS: test-server 1 /server/initialize
PASS: test-server 2 /server/initialize-no-address
PASS: test-server 3 /server/open-session
PASS: test-server 4 /server/open-session-write-protected
PASS: test-server 5 /server/all/initialize
PASS: test-server 6 /server/all/initialize-no-address
PASS: test-server 7 /server/all/open-session
ERROR: test-conf - missing test plan
PASS: test-rpc 1 /rpc/new-free
PASS: test-rpc 2 /rpc/uint16
PASS: test-rpc 3 /rpc/uint16-static
...
test-conf: common/test.c:613: p11_test_copy_setgid: Assertion `false && "this code should not be reached"' failed.
./build/litter/tap-driver.sh: line 639: 25893 Aborted                 (core dumped) "$@"
ERROR: test-conf - missing test plan

============================================================================
Testsuite summary for p11-kit 0.23.16
============================================================================
# TOTAL: 739
# PASS:  737
# SKIP:  0
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 2
============================================================================
See ./test-suite.log
Please report to https://github.com/p11-glue/p11-kit/issues
============================================================================

```

**Metadata**
`nix run nixpkgs.nix-info -c nix-info -m` does not work in my installation!

```
ubuntu@cdff2fa33bd1:~$ nix run nixpkgs.nix-info -c nix-info -m
error: attribute 'nixpkgs' in selection path 'nixpkgs.nix-info' not found
ubuntu@cdff2fa33bd1:~$ nix run nixpkgs-unstable.nix-info -c nix-info -m
error: attribute 'nixpkgs-unstable' in selection path 'nixpkgs-unstable.nix-info' not found
ubuntu@cdff2fa33bd1:~$ nix run nix-info -c nix-info -m
error: attribute 'nix-info' in selection path 'nix-info' not found
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72838
