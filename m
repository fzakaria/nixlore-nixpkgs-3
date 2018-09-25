From: "kazcw" <kazcw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustup not patchelfing all its downloaded binaries
Date: Tue, 25 Sep 2018 23:42:04 +0000
Message-ID: <47374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47374
X-GitHub-Login: kazcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A Rust toolchain downloaded through the `rustup` package installs a `rust-lld` binary that lacks `libstdc++.so.6`. This doesn't seem to be a problem when using `cargo` or `rustc` with default options, but breaks `rustc` when targeting WASM.

### Steps to reproduce

1. Install `rustup`:
`nix-shell -iA rustup`
2. Use `rustup` to install a toolchain, nightly for example:
`rustup toolchain install nightly-x86_64-unknown-linux-gnu`
3. Observe the missing library:
`ldd ~/.rustup/toolchains/nightly-x86_64-unknown-linux-gnu/lib/rustlib/x86_64-unknown-linux-gnu/bin/rust-lld`
(Interesting part of output is: `libstdc++.so.6 => not found`)
4. (Optional): add WASM target to rustup, try to cross-compile something, get a loquacious error that ends with `rust-lld: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.66, NixOS, 18.03.133231.01f5e794913 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.133231.01f5e794913, unstable-19.03pre152634.218ce4de508"`
 - channels(kaz): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47374
