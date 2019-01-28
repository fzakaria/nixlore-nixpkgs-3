From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia 1.0 fails to build
Date: Mon, 28 Jan 2019 20:11:27 +0000
Message-ID: <54634.c458283074@nixpkgs.nixlore.dev>
In-Reply-To: <54634@nixpkgs.nixlore.dev>
References: <54634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54634#issuecomment-458283074
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`julia` in `unstable` also fails to build. This is on the same machine:

```
    Test                            |               1                 1
    UUIDs                           |               1                 1
    Unicode                         |               1                 1
    Dates/accessors                 |  7723858                  7723858
    Dates/periods                   |      681                      681
    LibGit2/libgit2                 |      670              1       671
    precompile                      |       90                       90
    SharedArrays                    |      110                      110
    stress                          |      119                      119
    FAILURE

The global RNG seed was 0x2840dfd1cf210f3b0e15757a8663a485.

Error in testset Dates/query:
Error During Test at none:1
  Test threw exception
  Expression: Dates/query
  ProcessExitedException()
Error in testset Dates/ranges:
Error During Test at none:1
  Test threw exception
  Expression: Dates/ranges
  ProcessExitedException()
Error in testset Dates/rounding:
Error During Test at none:1
  Test threw exception
  Expression: Dates/rounding
  ProcessExitedException()

...

Error in testset SuiteSparse:
Error During Test at none:1
  Test threw exception
  Expression: SuiteSparse
  ProcessExitedException()
Error in testset Test:
Error During Test at none:1
  Test threw exception
  Expression: Test
  ProcessExitedException()
Error in testset UUIDs:
Error During Test at none:1
  Test threw exception
  Expression: UUIDs
  ProcessExitedException()
Error in testset Unicode:
Error During Test at none:1
  Test threw exception
  Expression: Unicode
  ProcessExitedException()
ERROR: LoadError: Test run finished with errors
in expression starting at /build/source/test/runtests.jl:61
make[1]: *** [Makefile:22: all] Error 1
make[1]: Leaving directory '/build/source/test'
make: *** [Makefile:600: testall] Error 2
builder for '/nix/store/xqzryrs8d078663pwm9j1f9yq05rj537-julia-1.0.3.drv' failed with exit code 2
cannot build derivation '/nix/store/nzikrmkb10vpl46cg2895s2fnmz0mfpf-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7z231h6iw1s9r7yw0j3zlcjsk50xm81w-xsession.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6q90fx2ackkpp0cqapigxq9rv5jz81v6-nixos-system-7thChamber-18.09.1974.50f41ea2fcf.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6q90fx2ackkpp0cqapigxq9rv5jz81v6-nixos-system-7thChamber-18.09.1974.50f41ea2fcf.drv' failed
```
