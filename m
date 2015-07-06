From: "spl" <spl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcjs broken?
Date: Mon, 06 Jul 2015 14:06:54 +0000
Message-ID: <8663.c118866199@nixpkgs.nixlore.dev>
In-Reply-To: <8663@nixpkgs.nixlore.dev>
References: <8663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8663#issuecomment-118866199
X-GitHub-Login: spl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may have been the old nixpkgs. I rebuilt with 6bb0436bb3b773b741d842d27f1b7a84596891e8 and failed at attoparsec:

```
Preprocessing test suite 'tests' for attoparsec-0.13.0.0...
[ 1 of 25] Compiling QC.Rechunked     ( tests/QC/Rechunked.hs, dist/build/tests/tests-tmp/QC/Rechunked.dyn_o )
[...]
[25 of 25] Compiling Main             ( tests/QC.hs, dist/build/tests/tests-tmp/Main.dyn_o )
Linking dist/build/tests/tests ...
running tests
Running 1 test suites...
Test suite tests: RUNNING...
bs:
  anyWord8: [OK, passed 100 tests]
[...]
  members: [OK, passed 100 tests]
  nonmembers: [Failed]
*** Failed! Exception: 'Prelude.chr: bad argument: 140737122496936' (after 11 tests and 1 shrink):
"xA\EMbR"
"J\SYN\ETBq"
(used seed -2009180548307453083)

         Properties   Total
 Passed  64           64
 Failed  1            1
 Total   65           65
Test suite tests: FAIL
Test suite logged to: dist/test/attoparsec-0.13.0.0-tests.log
0 of 1 test suites (0 of 1 test cases) passed.
builder for ‘/nix/store/v5gbfalxp6wvpj2f4hjmak3aq27p2cqp-haskell-attoparsec-0.13.0.0.drv’ failed with exit code 1
```

This seems to be due to upstream: bos/attoparsec#103
