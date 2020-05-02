From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages: failed to create OS thread: Cannot allocate memory
Date: Sat, 02 May 2020 03:12:48 +0000
Message-ID: <86496.c622660482@nixpkgs.nixlore.dev>
In-Reply-To: <86496@nixpkgs.nixlore.dev>
References: <86496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86496#issuecomment-622660482
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I was able to reproduce the error you're seeing:

```
nix-repl> :b (import (builtins.fetchTarball "https://nixos.org/channels/nixos-20.03/nixexprs.tar.xz") {}).haskell.packages.ghc865.hedgehog.overrideAttrs (_: { preCheck = "ulimit -v 8388608"; })
builder for '/nix/store/z5sn9pxvbasmzk1is39aka55jks2nsnq-hedgehog-1.0.2.drv' failed with exit code 1; last 10 log lines:
  [7 of 8] Compiling Test.Hedgehog.Zip ( test/Test/Hedgehog/Zip.hs, dist/build/test/test-tmp/Test/Hedgehog/Zip.o )
  [8 of 8] Compiling Main             ( test/test.hs, dist/build/test/test-tmp/Main.o )
  Linking dist/build/test/test ...
  running tests
  Running 1 test suites...
  Test suite test: RUNNING...
  test: failed to create OS thread: Cannot allocate memory
  Test suite test: FAIL
  Test suite logged to: dist/test/hedgehog-1.0.2-test.log
  0 of 1 test suites (0 of 1 test cases) passed.
[0 built (1 failed), 54 copied (1767.3 MiB), 142.5 MiB DL]
error: build of '/nix/store/z5sn9pxvbasmzk1is39aka55jks2nsnq-hedgehog-1.0.2.drv' failed
```

I have one question and one suggestion for you:

- What do other packages do in this scenario?  I imagine is it a relatively(?) common case for packages to require a lot of memory either to be built or to run the tests?  How is this handled in other places in nixpkgs?

- In this instance, it seems like we could just disable the tests for `hedgehog`?  That would probably solve the problem for you, and make sure you could compile cachix?  (You could probably also just do this locally.)  

    Here is how to disable tests:

    ```
    nix-repl> :b with import (builtins.fetchTarball "https://nixos.org/channels/nixos-20.03/nixexprs.tar.xz") {}; haskell.lib.dontCheck haskell.packages.ghc865.hedgehog
    ```
