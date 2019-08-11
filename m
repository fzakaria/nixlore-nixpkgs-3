From: "ehamberg" <ehamberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?perl5.28.2-String-ShellQuote-1.04_fails_to_build_on_macOS_?= =?utf-8?q?=E2=80=93_leading_to_sqitch-pg_failing_to_install?=
Date: Sun, 11 Aug 2019 12:17:41 +0000
Message-ID: <66479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66479
X-GitHub-Login: ehamberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`perl5.28.2-String-ShellQuote-1.04` fails to build on macOS and has been failing for a while: https://hydra.nixos.org/job/nixpkgs/staging-next/perl528Packages.StringShellQuote.x86_64-darwin

This leads to not being able to install `sqitch-pg-0.9999`.


**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p sqitchPg`
```
copying path '/nix/store/csxlcsjydmayiciimd42f1ncl56s11pp-stdenv-darwin' from 'https://cache.nixos.org'...
building '/nix/store/bnvkkpi8j49mzd2a20c7qrrg9nf9yicw-perl5.28.2-String-ShellQuote-1.04.drv'...
unpacking sources
unpacking source archive /nix/store/v41xb8hmgrz0d9csh6xwnjcpa5ylnm11-String-ShellQuote-1.04.tar.gz
source root is String-ShellQuote-1.04
setting SOURCE_DATE_EPOCH to timestamp 1276286986 of file String-ShellQuote-1.04/META.yml
patching sources
configuring
patching ./test.t...
patching ./shell-quote...
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for String::ShellQuote
Writing MYMETA.yml and MYMETA.json
no configure script, doing nothing
building
build flags: SHELL=/nix/store/5frlp3yii9vhxx6sc4daw3vzs7r3w7k5-bash-4.4-p23/bin/bash
cp ShellQuote.pm blib/lib/String/ShellQuote.pm
cp shell-quote blib/script/shell-quote
"/nix/store/3mxzksvycp6sk730zqqzch3qwla3hfhd-perl-5.28.2/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/shell-quote
Manifying 1 pod document
Manifying 1 pod document
running tests
check flags: SHELL=/nix/store/5frlp3yii9vhxx6sc4daw3vzs7r3w7k5-bash-4.4-p23/bin/bash VERBOSE=y test
PERL_DL_NONLAZY=1 "/nix/store/3mxzksvycp6sk730zqqzch3qwla3hfhd-perl-5.28.2/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" test.t
test.t ..
Failed 4/33 subtests

Test Summary Report
-------------------
test.t (Wstat: 0 Tests: 33 Failed: 4)
  Failed tests:  30-33
Files=1, Tests=33,  0 wallclock secs ( 0.01 usr  0.01 sys +  0.01 cusr  0.01 csys =  0.04 CPU)
Result: FAIL
Failed 1/1 test programs. 4/33 subtests failed.
make: *** [Makefile:857: test_dynamic] Error 255
builder for '/nix/store/bnvkkpi8j49mzd2a20c7qrrg9nf9yicw-perl5.28.2-String-ShellQuote-1.04.drv' failed with exit code 2
cannot build derivation '/nix/store/y9hw0rj34w1lmjrpscri9z0smsfifpb4-perl5.28.2-App-Sqitch-0.9999.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kxs1jw4yqhyx6kfv9bm29j26yxizv7kp-sqitch-pg-0.9999.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kxs1jw4yqhyx6kfv9bm29j26yxizv7kp-sqitch-pg-0.9999.drv' failed
```

**Expected behavior**
Expected to get a nix-shell with sqitch-pg available.

**Additional context**
Build history of `sqitch-pg-0.9999`: https://hydra.nixos.org/job/nixpkgs/trunk/sqitchPg.x86_64-darwin

**Metadata**
```
❯ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(ehamberg): `"nixpkgs-19.09pre188239.c0e56afddbc"`
 - channels(root): `"nixpkgs-18.09pre139198.9d0b6b9dfc9"`
 - nixpkgs: `/Users/ehamberg/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66479
