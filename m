From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inkscape 0.92.3 failing to build an Darwin with "Argument list too long"
Date: Thu, 19 Apr 2018 21:20:02 +0000
Message-ID: <39175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39175
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was built using nixpgks-unstable d91caac6c3e58b8a5f4721c0a6cc8f0dc3b93fd3

```
$ nix build nixpkgs.inkscape
builder for '/nix/store/9hv124k15gh4wdx5z3nrkbk72ja448xh-inkscape-0.92.3.drv' failed with exit code 2; last 10 log lines:
  [ 88%] Building CXX object src/CMakeFiles/inkscape_base.dir/sp-tspan.cpp.o
  [ 88%] Building CXX object src/CMakeFiles/inkscape_base.dir/sp-use-reference.cpp.o
  [ 89%] Building CXX object src/CMakeFiles/inkscape_base.dir/sp-use.cpp.o
  [ 89%] Building CXX object src/CMakeFiles/inkscape_base.dir/splivarot.cpp.o
  [ 89%] Building CXX object src/CMakeFiles/inkscape_base.dir/viewbox.cpp.o
  [ 89%] Linking CXX shared library ../lib/libinkscape_base.dylib
  /nix/store/8b0gj3bmcy5bh1zcnhn0146199b3m5kb-clang-wrapper-5.0.1/bin/clang++: line 183: /nix/store/p85m242dg1zd85ln3cg0agx0q1n0n6h0-clang-5.0.1/bin/clang++: Argument list too long
  make[2]: *** [src/CMakeFiles/inkscape_base.dir/build.make:18100: lib/libinkscape_base.dylib] Error 126
  make[1]: *** [CMakeFiles/Makefile2:695: src/CMakeFiles/inkscape_base.dir/all] Error 2
  make: *** [Makefile:130: all] Error 2
cannot build derivation '/nix/store/1dkqbwlnx1fxc9gy0vcpc9m5c0i7vbjw-system-applications.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xii7570acgzsy42aj844wwj5hh7y4x3w-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/93xjrg7ky7r8bxgsl00vqy22jm9wpbmw-darwin-system-18.09.git.b0826c4.drv': 1 dependencies couldn't be built
[0 built (1 failed), 0.0 MiB DL]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39175
