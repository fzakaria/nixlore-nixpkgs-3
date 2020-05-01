From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages: failed to create OS thread: Cannot allocate memory
Date: Fri, 01 May 2020 21:19:56 +0000
Message-ID: <86496.c622573040@nixpkgs.nixlore.dev>
In-Reply-To: <86496@nixpkgs.nixlore.dev>
References: <86496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86496#issuecomment-622573040
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works in 19.09:
```
nix-repl> :b (import (builtins.fetchTarball "https://nixos.org/channels/nixos-19.09/nixexprs.tar.xz") {}).haskell.packages.ghc865.hedgehog.overrideAttrs (_: { preCheck = "ulimit -v 8388608"; }) 

this derivation produced the following outputs:
  doc -> /nix/store/6xshn1jf5pjs1d4q01fyw0rbgcikmcmh-hedgehog-1.0-doc
  out -> /nix/store/2spiac2pv2z3l4xlhjp8px5q96wav8jd-hedgehog-1.0

```

Broken in 20.03:
```
nix-repl> :b (import (builtins.fetchTarball "https://nixos.org/channels/nixos-20.03/nixexprs.tar.xz") {}).haskell.packages.ghc865.hedgehog.overrideAttrs (_: { preCheck = "ulimit -v 8388608"; })
builder for '/nix/store/z5sn9pxvbasmzk1is39aka55jks2nsnq-hedgehog-1.0.2.drv' failed with exit code 1; last 10 log lines:
  ━━━ Test.Hedgehog.Applicative ━━━
    ✓ prop_StateT_outside passed 100 tests.
    ✓ 1 succeeded.
  ━━━ Test.Hedgehog.Confidence ━━━
    ✓ prop_with_confidence passed 600 tests.
      number == 1 30% █████▉·············· ✓ 20%
  test: failed to create OS thread: Cannot allocate memory
  Test suite test: FAIL
  Test suite logged to: dist/test/hedgehog-1.0.2-test.log
  0 of 1 test suites (0 of 1 test cases) passed.
[0 built (1 failed)]
error: build of '/nix/store/z5sn9pxvbasmzk1is39aka55jks2nsnq-hedgehog-1.0.2.drv' failed
```
