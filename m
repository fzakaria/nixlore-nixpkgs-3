From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.5.1 -> 2.5.2
Date: Sun, 12 Jan 2020 03:58:23 +0000
Message-ID: <77114.c573379739@nixpkgs.nixlore.dev>
In-Reply-To: <77114@nixpkgs.nixlore.dev>
References: <77114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77114#issuecomment-573379739
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds on ofborg but timed out for me in `nix-review`:

```
36/37 Test #13: testmodified .....................   Passed    9.89 sec
37/37 Test #37: testcli ..........................Child aborted***Exception: 300.14 sec
QStandardPaths: XDG_RUNTIME_DIR not set, defaulting to '/build/runtime-nixbld'
********* Start testing of TestCli *********
Config: Using QtTest library 5.12.6, Qt 5.12.6 (x86_64-little_endian-lp64 shared (dynamic) release build; by GCC 9.2.0)
QWARN  : TestCli::initTestCase() Couldn't load translations.
Fontconfig error: Cannot load default config file
PASS   : TestCli::initTestCase()
PASS   : TestCli::testBatchCommands()

=== Received signal at function time: 300000ms, total time: 300102ms, dumping stack ===
=== End of stack trace ===
QFATAL : TestCli::testAdd() Test function timed out
FAIL!  : TestCli::testAdd() Received a fatal error.
   Loc: [Unknown file(0)]
Totals: 2 passed, 1 failed, 0 skipped, 0 blacklisted, 300104ms
********* Finished testing of TestCli *********


97% tests passed, 1 tests failed out of 37

Total Test time (real) = 301.16 sec

The following tests FAILED:
         37 - testcli (Child aborted)
Errors while running CTest
make: *** [Makefile:86: test] Error 8
builder for '/nix/store/45grphlsn9mx3iy5sll3f136h1ivvx05-keepassxc-2.5.2.drv' failed with exit code 2
```
