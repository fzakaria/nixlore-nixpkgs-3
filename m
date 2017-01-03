From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell Z3 package can't find libz3.dylib at run-time on Darwin
Date: Tue, 03 Jan 2017 19:41:55 +0000
Message-ID: <16357.c270204485@nixpkgs.nixlore.dev>
In-Reply-To: <16357@nixpkgs.nixlore.dev>
References: <16357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16357#issuecomment-270204485
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/commit/19e2e7290a25819bd66a94db389e7e0d268f7fc0 (cc @LnL7) this builds correctly, but fails in check phase:

```
Linking dist/build/spec/spec ...
running tests
Running 1 test suites...
Test suite spec: RUNNING...
dyld: Library not loaded: libz3.dylib
  Referenced from: /private/var/folders/v0/ydgx93x96375ws14_16p93gr0000gq/T/nix-build-z3-4.1.0.drv-0/z3-4.1.0/dist/build/spec/spec
  Reason: image not found
Test suite spec: FAIL
Test suite logged to: dist/test/z3-4.1.0-spec.log
0 of 1 test suites (0 of 1 test cases) passed.
```

We may tweak the workaround to also work there, but I'm hoping to get information upstream and fix this also for stack projects using Nix: https://github.com/haskell/cabal/pull/2255#issuecomment-270197512
