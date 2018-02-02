From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Carnix: 0.6.1 -> 0.6.4
Date: Fri, 02 Feb 2018 01:41:03 +0000
Message-ID: <34363.c362459432@nixpkgs.nixlore.dev>
In-Reply-To: <34363@nixpkgs.nixlore.dev>
References: <34363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34363#issuecomment-362459432
X-GitHub-Login: boxofrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes to features in carnix 0.6.4 cause an error in my Rust project when building the num-complex crate as an indirect dependency.
```
project
 |
 +-- chrono
 |    |
 |    `-- num
 |         |
 |         `-- num-complex
 |
 `-- ndarray
      |
      `-- num-complex

```
Build error with Carnix 0.6.4 (Click to expand)
```
Building src/lib.rs (num-complex)
Running rustc --crate-name num_complex src/lib.rs --crate-type lib -C opt-level=3 -C metadata=b465201f42 -C extra-filename=-b465201f42 --cfg feature="rustc-serialize" --cfg feature="default" --out-dir target/lib --emit=dep-info,link -L dependency=target/deps --extern num_traits=/nix/store/8j3a9q8gjsf4l5iyn84x72ycnj9zdpwj-rust_num-traits-0.1.42/lib/libnum_traits-cd53366641.rlib --cap-lints allow --color always
error[E0658]: use of unstable library feature 'rustc_private': this crate is being loaded from the sysroot, an unstable location; did you mean to load this crate from crates.io via `Cargo.toml` instead? (see issue #27812)
  --> src/lib.rs:20:1
   |
20 | extern crate rustc_serialize;
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |
   = help: add #![feature(rustc_private)] to the crate attributes to enable

error: aborting due to previous error

builder for ‘/nix/store/9ahmk3pwakplbsa7p851glb08fcg532i-rust_num-complex-0.1.41.drv’ failed with exit code 101
cannot build derivation ‘/nix/store/s95h8rhcpd6sz7hzw5s52mmy89vf89mw-rust_fuzzyd-0.13.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/s95h8rhcpd6sz7hzw5s52mmy89vf89mw-rust_fuzzyd-0.13.0.drv’ failed
```
Building my project with carnix 0.6.1 works fine, and 0.5.2 before that.

Build log for num_complex with carnix 0.6.1 (Click to expand)
```
Building src/lib.rs (num-complex)
Running rustc --crate-name num_complex src/lib.rs --crate-type lib -C opt-level=3 -C metadata=b465201f42 -C extra-filename=-b465201f42 --out-dir target/lib --emit=dep-info,link -L dependency=target/deps --extern num_traits=/nix/store/4jk3mkvgnbqamfnwng2gw01yy3pbr6dl-rust_num-traits-0.1.42/lib/libnum_traits-cd53366641.rlib --cap-lints allow --color always
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nssfaramr4abs3xkhls1q4yqxwshlwj6-rust_num-complex-0.1.41
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nssfaramr4abs3xkhls1q4yqxwshlwj6-rust_num-complex-0.1.41/lib
patching script interpreter paths in /nix/store/nssfaramr4abs3xkhls1q4yqxwshlwj6-rust_num-complex-0.1.41
checking for references to /tmp/nix-build-rust_num-complex-0.1.41.drv-0 in /nix/store/nssfaramr4abs3xkhls1q4yqxwshlwj6-rust_num-complex-0.1.41...
building path(s) ‘/nix/store/a94q4jagrzq21xn43f0k3rs4f0w6xi24-rust_num-integer-0.1.35’
unpacking sources
unpacking source archive /nix/store/j7v77a00h3cn91w19i9jjl5zajix0n2h-num-integer-0.1.35.tar.gz
source root is num-integer-0.1.35.tar.gz
patching sources
configuring
no configure script, doing nothing
building
```
Comparing the `rustc` commands shows that 0.6.4 added `--cfg feature="rustc-serialize"`.
```diff
- Running rustc --crate-name num_complex src/lib.rs --crate-type lib -C opt-level=3 -C metadata=b465201f42 -C extra-filename=-b465201f42 --out-dir target/lib --emit=dep-info,link -L dependency=target/deps --extern num_traits=/nix/store/4jk3mkvgnbqamfnwng2gw01yy3pbr6dl-rust_num-traits-0.1.42/lib/libnum_traits-cd53366641.rlib --cap-lints allow --color always
+ Running rustc --crate-name num_complex src/lib.rs --crate-type lib -C opt-level=3 -C metadata=b465201f42 -C extra-filename=-b465201f42 --cfg feature="rustc-serialize" --cfg feature="default" --out-dir target/lib --emit=dep-info,link -L dependency=target/deps --extern num_traits=/nix/store/8j3a9q8gjsf4l5iyn84x72ycnj9zdpwj-rust_num-traits-0.1.42/lib/libnum_traits-cd53366641.rlib --cap-lints allow --color always
```
I'm not sure which is doing the wrong thing:

* 0.6.1 wrongly fails to enable a default feature and compiles, or
* 0.6.4 wrongly enables a default feature and the build fails.

I don't want to hijack this PR with a bug discussion, so if there's a better place to discuss, I can open a github issue or pijul discussion or whatever else is preferred and create an [SSCCE](http://www.sscce.org/).
