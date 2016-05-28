From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustPackage fails with cargo 0.10.0
Date: Sat, 28 May 2016 00:56:15 +0000
Message-ID: <15767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15767
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`buildRustPackage` fails with `cargo-0.10.0`. I located two issues:
- Cargo tries to create a lockfile in `$CARGO_HOME/registry/index/$indexHash/.cargo-index.lock`

This is easily fixed by creating a symlink-tree instead of linking `$indexHash` to the nix-store directly.
- Cargo tries to fetch the registry from `file:///dev/null` 

I don't seem to be able to track this one down. See the following output (with `RUST_LOG=debug` set):

```
these derivations will be built:
  /nix/store/xmhh0dypjnhcd49ykss8c3x4bxjvp9xi-rustfmt-0.4.drv
building path(s) ‘/nix/store/dlch40w9lvia203zyk8qnqn8mh97m7lf-rustfmt-0.4’
unpacking sources
unpacking source archive /nix/store/i0q0g2fg3xhhzcyv4y95gh74zkn9j2gc-rustfmt-19768da5c97c108a05e6f545b73ba4b76d1b1788-src
source root is rustfmt-19768da5c97c108a05e6f545b73ba4b76d1b1788-src
Using cargo deps from /nix/store/k3mxzp6n0sp4bszhklp02y8g2vrrb2zs-rustfmt-0.4-fetch
Using indexHash '-2304f9dd481834b8'
DEBUG:cargo::core::registry: load/missing  file:///tmp/nix-build-rustfmt-0.4.drv-0/rustfmt-19768da5c97c108a05e6f545b73ba4b76d1b1788-src
DEBUG:cargo::core::registry: load/missing  registry file:///dev/null
    Updating registry `file:///dev/null`
DEBUG:cargo: handle_error; err=CliError { error: ChainedError { error: failed to fetch `file:///dev/null`, cause: Error { code: -1, klass: 6, message: "Could not find repository from \'/dev/null\'" } }, unknown:
true, exit_code: 101 }
error: An unknown error occurred
```

The source for `rustfmt` is at `/tmp/nix-build-rustfmt-0.4.drv-0/rustfmt-19768da5c97c108a05e6f545b73ba4b76d1b1788-src` - I don't know why cargo thinks it's missing. Looking at the implementation of cargo (`registry.rs:93`) doesn't really help.
## Steps to reproduce

```
git clone git@github.com:the-kenny/nixpkgs.git --branch rust-cargo-0.10.0
cd nixpkgs
nix-build . -A rustfmt
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15767
