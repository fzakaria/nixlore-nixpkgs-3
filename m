From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rust compiler does not build on Raspbian Linux (Raspberry Pi 4)
Date: Fri, 01 Nov 2019 19:18:55 +0000
Message-ID: <72473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72473
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Building `rustc` on Raspbian linux (on a Raspberry Pi 4) fails with the following error message:
```
# Executed on Raspberry Pi 4, Raspbian, 4.19.66-v7l+ #1253 SMP Thu Aug 15 12:02:08 BST 2019 armv7l GNU/Linux
% git checkout f81600619171febcee723db6796d0045552a660f && nix-build . -aV pkgs.rustc

error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `/build/rustc-1.38.0-src/build/bootstrap/debug/rustc - --crate-name ___ --print=file-names -Ccodegen-units=10 --target armv7l-unknown-linux-gnueabihf --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro` (exit code: 1)
--- stderr
error: Error loading target specification: Could not find specification for target "armv7l-unknown-linux-gnueabihf"
  |
  = help: Use `--print target-list` for a list of built-in targets


command did not execute successfully: "/nix/store/3azy4bjmgfxi67xmziqrpsp2q7nqrv84-cargo-bootstrap-1.37.0/bin/cargo" "build" "--target" "armv7l-unknown-linux-gnueabihf" "-j" "4" "--release" "--frozen" "--features" "panic-unwind backtrace profiler compiler-builtins-c" "--manifest-path" "/build/rustc-1.38.0-src/src/libstd/Cargo.toml" "--message-format" "json"
expected success, got: exit code: 101
```
Note that I also had to disable the `m_hugefile` test in `e2fsprogs` because it was failing (as a dependency of the `pkgs.fd` package, which is written in Rust).

**To Reproduce**
Steps to reproduce the behavior:
1. Find a Raspberry Pi 4 with Raspbian 10 (4.19.66-v7l+ #1253 SMP Thu Aug 15 12:02:08 BST 2019 armv7l GNU/Linux)
1. Checkout nixpkgs on a recent commit SHA (I used `f81600619171febcee723db6796d0045552a660f`)
1. Disable the `m_hugefile` test in `e2fsprogs` package (it's consistently failing on ARMv7v Raspbian)
1. Run `nix-build . -aV pkgs.rustc`

**Expected behavior**
The Rust compiler should have been built and `.result/bin/rustc` should execute without problems.

**Screenshots**
Not applicable.

**Additional context**
It looks like Nix's platform string `armv7l-unknown-linux-gnueabihf` is passed directly to `rustc`. Unfortunately, `rustc` doesn't know about `armv7l`. However, it turns out `rustc` accepts the following ARMv7 target strings:

- armv7-linux-androideabi
- armv7-unknown-cloudabi-eabihf
- armv7-unknown-freebsd
- armv7-unknown-linux-gnueabi
- armv7-unknown-linux-gnueabihf
- armv7-unknown-linux-musleabi
- armv7-unknown-linux-musleabihf
- armv7-unknown-netbsd-eabihf
- armv7-wrs-vxworks
- armv7r-none-eabi
- armv7r-none-eabihf

After a bit of testing, I discovered that `rustc` compiles successfully if we transform Nix's platform string from `armv7l-*` to `armv7-*`.

**Metadata**
- system: `"armv7l-linux"`
- host os: `Linux 4.19.66-v7l+, Raspbian GNU/Linux, 10 (buster)`
- multi-user?: `no`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3.1`
- channels(mat): `"nixpkgs-20.03pre197736.91d5b3f07d2"`
- nixpkgs: `/home/pi/programming/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - rustc
# a list of nixos modules affected by the problem
module: []
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72473
