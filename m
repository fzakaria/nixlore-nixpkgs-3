From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inkscape fails with argument list too long
Date: Sat, 16 Jun 2018 10:11:52 +0000
Message-ID: <42093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42093
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is blocking nixpkgs-unstable, all jobs that are part of unstable should probably also have a maintainer.

/cc @matthewbauer

```
[ 89%] Building CXX object src/CMakeFiles/inkscape_base.dir/splivarot.cpp.o
[ 89%] Building CXX object src/CMakeFiles/inkscape_base.dir/viewbox.cpp.o
[ 89%] Linking CXX shared library ../lib/libinkscape_base.dylib
/nix/store/jpwsh1pzwnizdzqk2l266526j9ap1r5j-clang-wrapper-5.0.2/bin/clang++: line 183: /nix/store/zq6w7nl1fgkm2449ip0f5rbjbczn8lb7-clang-5.0.2/bin/clang++: Argument list too long
make[2]: *** [src/CMakeFiles/inkscape_base.dir/build.make:10488: lib/libinkscape_base.dylib] Error 126
make[1]: *** [CMakeFiles/Makefile2:695: src/CMakeFiles/inkscape_base.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/xq31kqr6k7rhnvplil8i54b310cbh7ql-inkscape-0.92.3.drv' failed with exit code 2
```

### Steps to reproduce

https://hydra.nixos.org/build/75956995

```sh
nix-build pkgs/top-level/release.nix -A inkscape.x86_64-darwin
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42093
