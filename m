From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Julia 1.0 fails to build
Date: Sat, 26 Jan 2019 18:10:06 +0000
Message-ID: <54634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54634
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
trying to install julia 1.0. This is on a 2014 macbook air. I also cannot get julia 0.7 to build either. julia 0.6 seems to work fine though

fails to after running tests:
```
    Future                          |       33                      33
    InteractiveUtils                |      109                     109
    Libdl                           |       63             1        64
    Logging                         |       36                      36
    FileWatching                    |      509     1               510
    Markdown                        |      232                     232
    Mmap                            |      131                     131
    Printf                          |      739                     739
    Profile                         |       10                      10
    Distributed                     |                         No tests
    REPL                            |      990             5       995
    LibGit2/libgit2                 |      670             1       671
    Sockets                         |                         No tests
    Random                          |   203071                  203071
    Serialization                   |      106                     106
    SHA                             |        1                       1
    UUIDs                           |       10                      10
    Statistics                      |      578                     578
    Unicode                         |      752                     752
    Test                            |      285            14       299
    SuiteSparse                     |      761                     761
    precompile                      |       90                      90
    SharedArrays                    |      110                     110
    stress                          |      119                     119
    FAILURE

The global RNG seed was 0x3a42f898e1b0499dc0f413cf4957cc3b.

Error in testset FileWatching:
Test Failed at /build/source/usr/share/julia/stdlib/v1.0/FileWatching/test/runtests.jl:184
  Expression: 0.001 <= #= /build/source/usr/share/julia/stdlib/v1.0/FileWatching/test/runtests.jl:184 =# @elapsed(#= /build/source/usr/share/julia/stdlib/v1.0/FileWatching/test/runtests.jl:184 =# @test(watch_folder(dir, 0.004) == ("" => FileWatching.FileEvent()))) <= 2
   Evaluated: 0.001 <= 2.539912317 <= 2
ERROR: LoadError: Test run finished with errors
in expression starting at /build/source/test/runtests.jl:61
make[1]: *** [Makefile:22: all] Error 1
make[1]: Leaving directory '/build/source/test'
make: *** [Makefile:602: testall] Error 2
builder for '/nix/store/6qrgnpd2qr6h4arqfl5yc959p6n2cmcw-julia-1.0.3.drv' failed with exit code 2
error: build of '/nix/store/6qrgnpd2qr6h4arqfl5yc959p6n2cmcw-julia-1.0.3.drv' failed
```
### Steps to reproduce
run: `nix-env -iA nixos.julia_10` or add `julia_10` in `configuration.nix`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
➜  ~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.94, NixOS, 18.09.1974.50f41ea2fcf (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"unstable-19.03pre166987.bc41317e243, nixos-18.09.1974.50f41ea2fcf"`
 - channels(doyougnu): `"nixpkgs-19.03pre164887.4001dd679f3"`
 - nixpkgs: `/home/doyougnu/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54634
