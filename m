From: "notriddle" <notriddle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: Replace hyphen with underscore in env variables
Date: Sun, 24 May 2020 18:21:02 +0000
Message-ID: <88054.c633271437@nixpkgs.nixlore.dev>
In-Reply-To: <88054@nixpkgs.nixlore.dev>
References: <88054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88054#issuecomment-633271437
X-GitHub-Login: notriddle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't find any good docs on this, so just as a note, I actually ran that test suite by executing `nix-build -A buildRustCrateTests.test` *from the root of the nixpkgs repository*. Is there a better way?

Running it against master, with the test case cherry-picked
```
$ nix-build -A buildRustCrateTests.test
these derivations will be built:
  /nix/store/qrx5z7fzygckbk3dqvif0kczylk2m6ya-rust_foo-0.1.0.drv
  /nix/store/dnjnc55hzx1a9qqnnxx4j8h6kqsw16qc-run-buildRustCrate-foo-test.drv
  /nix/store/qzqv6gipvp0zjwpbivz2hj7spnjib9rw-buildRustCrate-tests.drv
building '/nix/store/qrx5z7fzygckbk3dqvif0kczylk2m6ya-rust_foo-0.1.0.drv'...
unpacking sources
unpacking source archive /nix/store/ccsm2m5ihgngmdprix638dnvyk7njmqb-build-script-and-include-dir-foo
source root is build-script-and-include-dir-foo
patching sources
configuring
Running cd .
/nix/store/969yral7dpsanjracak90xy0nbny7jpb-rust_bar-0.1.0-lib/env: line 1: export: `DEP_bar_INCLUDE-DIR=/build/build-script-and-include-dir-bar/src': not a valid identifier
builder for '/nix/store/qrx5z7fzygckbk3dqvif0kczylk2m6ya-rust_foo-0.1.0.drv' failed with exit code 1
cannot build derivation '/nix/store/dnjnc55hzx1a9qqnnxx4j8h6kqsw16qc-run-buildRustCrate-foo-test.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qzqv6gipvp0zjwpbivz2hj7spnjib9rw-buildRustCrate-tests.drv': 1 dependencies couldn't be built
error: build of '/nix/store/qzqv6gipvp0zjwpbivz2hj7spnjib9rw-buildRustCrate-tests.drv' failed
```
Running against my patch branch
```
$ nix-build -A buildRustCrateTests.test
these derivations will be built:
  /nix/store/fkc5r6ff6h610swk8psrvab21ycvqk8d-src.drv
  /nix/store/vigvvmh0iqfmrbv7dz3b4xp6d7sjjg5g-build-script-and-include-dir-bar.drv
  /nix/store/587pnaryla3d990drm0r4wwsxjv1drnd-rust_bar-0.1.0.drv
  /nix/store/m6657w9hp7xq7k8288y45ry62knkqn1p-rust_foo-0.1.0.drv
  /nix/store/hkc6h7rl07zz2sagvlk1kinhp5x2k4j7-run-buildRustCrate-foo-test.drv
  /nix/store/f8x6khaaqgqf75kjzb5r3qzdcjwnf5b6-buildRustCrate-tests.drv
building '/nix/store/fkc5r6ff6h610swk8psrvab21ycvqk8d-src.drv'...
building '/nix/store/vigvvmh0iqfmrbv7dz3b4xp6d7sjjg5g-build-script-and-include-dir-bar.drv'...
building '/nix/store/587pnaryla3d990drm0r4wwsxjv1drnd-rust_bar-0.1.0.drv'...
unpacking sources
unpacking source archive /nix/store/iqq9iwprbg5dx6fxcw1j405v792vgzr5-build-script-and-include-dir-bar
source root is build-script-and-include-dir-bar
patching sources
configuring
Running cd .
Building build.rs (bar)
Running rustc --crate-name build_script_build build.rs --crate-type bin -C opt-level=3 -C codegen-units=8 --out-dir target/build/bar --emit=dep-info,link -L dependency=target/buildDeps --cap-lints allow --color always
building
Building src/lib.rs (bar)
Running rustc --crate-name bar src/lib.rs --out-dir target/lib -L dependency=target/deps --cap-lints allow -C opt-level=3 -C codegen-units=8 --remap-path-prefix=/build=/ -C metadata=558120c4eb -C extra-filename=-558120c4eb --crate-type lib -L /build/build-script-and-include-dir-bar/target/build/bar.out --color always
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6fn30vzgln2ypbsa2s1pr7w9shbqz8g9-rust_bar-0.1.0
strip is /nix/store/a57856fs4m8ir6vlv14h3gq3sv9aq2lb-binutils-2.31.1/bin/strip
patching script interpreter paths in /nix/store/6fn30vzgln2ypbsa2s1pr7w9shbqz8g9-rust_bar-0.1.0
checking for references to /build/ in /nix/store/6fn30vzgln2ypbsa2s1pr7w9shbqz8g9-rust_bar-0.1.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/gdfh656q4wk2cl54j2rq4ls6dfkc08zs-rust_bar-0.1.0-lib
shrinking /nix/store/gdfh656q4wk2cl54j2rq4ls6dfkc08zs-rust_bar-0.1.0-lib/lib/bar/build_script_build
strip is /nix/store/a57856fs4m8ir6vlv14h3gq3sv9aq2lb-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gdfh656q4wk2cl54j2rq4ls6dfkc08zs-rust_bar-0.1.0-lib/lib 
patching script interpreter paths in /nix/store/gdfh656q4wk2cl54j2rq4ls6dfkc08zs-rust_bar-0.1.0-lib
checking for references to /build/ in /nix/store/gdfh656q4wk2cl54j2rq4ls6dfkc08zs-rust_bar-0.1.0-lib...
building '/nix/store/m6657w9hp7xq7k8288y45ry62knkqn1p-rust_foo-0.1.0.drv'...
unpacking sources
unpacking source archive /nix/store/ccsm2m5ihgngmdprix638dnvyk7njmqb-build-script-and-include-dir-foo
source root is build-script-and-include-dir-foo
patching sources
configuring
Running cd .
Building build.rs (foo)
Running rustc --crate-name build_script_build build.rs --crate-type bin -C opt-level=3 -C codegen-units=8 --out-dir target/build/foo --emit=dep-info,link -L dependency=target/buildDeps --extern bar=/nix/store/gdfh656q4wk2cl54j2rq4ls6dfkc08zs-rust_bar-0.1.0-lib/lib/libbar-558120c4eb.rlib --cap-lints allow --color always
building
Building foo (src/main.rs)
Running rustc --crate-name foo src/main.rs --crate-type bin -C opt-level=3 -C codegen-units=8 --remap-path-prefix=/build=/ --extern bar=/nix/store/gdfh656q4wk2cl54j2rq4ls6dfkc08zs-rust_bar-0.1.0-lib/lib/libbar-558120c4eb.rlib --out-dir target/bin -L dependency=target/deps --cap-lints allow -L /build/build-script-and-include-dir-foo/target/build/foo.out --color always
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ndi763vpajklcxs1wy7dhmvpsk2fds8b-rust_foo-0.1.0
shrinking /nix/store/ndi763vpajklcxs1wy7dhmvpsk2fds8b-rust_foo-0.1.0/bin/foo
strip is /nix/store/a57856fs4m8ir6vlv14h3gq3sv9aq2lb-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ndi763vpajklcxs1wy7dhmvpsk2fds8b-rust_foo-0.1.0/bin 
patching script interpreter paths in /nix/store/ndi763vpajklcxs1wy7dhmvpsk2fds8b-rust_foo-0.1.0
checking for references to /build/ in /nix/store/ndi763vpajklcxs1wy7dhmvpsk2fds8b-rust_foo-0.1.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/fbifzwkwh6vxc4ghjs419p6xwwdx81mv-rust_foo-0.1.0-lib
shrinking /nix/store/fbifzwkwh6vxc4ghjs419p6xwwdx81mv-rust_foo-0.1.0-lib/lib/foo/build_script_build
strip is /nix/store/a57856fs4m8ir6vlv14h3gq3sv9aq2lb-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fbifzwkwh6vxc4ghjs419p6xwwdx81mv-rust_foo-0.1.0-lib/lib 
patching script interpreter paths in /nix/store/fbifzwkwh6vxc4ghjs419p6xwwdx81mv-rust_foo-0.1.0-lib
checking for references to /build/ in /nix/store/fbifzwkwh6vxc4ghjs419p6xwwdx81mv-rust_foo-0.1.0-lib...
building '/nix/store/hkc6h7rl07zz2sagvlk1kinhp5x2k4j7-run-buildRustCrate-foo-test.drv'...
building '/nix/store/f8x6khaaqgqf75kjzb5r3qzdcjwnf5b6-buildRustCrate-tests.drv'...
/nix/store/1rqydxhx6lmscia5vslmi6h299c778ax-buildRustCrate-tests
```
In any case, @andir, I've added a regression test.
