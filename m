From: "nixbitcoin" <nixbitcoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LIBCLANG_PATH environment variable from inside .nix expression
Date: Mon, 17 Dec 2018 18:07:54 +0000
Message-ID: <52447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52447
X-GitHub-Login: nixbitcoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm running into this issue building a nix expression I wrote with nix-build.
```
error: failed to run custom build command for `librocksdb-sys v5.14.2`
process didn't exit successfully: `/tmp/nix-build-electrs-0.4.2.drv-0/source/target/release/build/librocksdb-sys-b927be1902a306da/build-script-build` (exit code: 101)
--- stdout
cargo:rerun-if-changed=build.rs
cargo:rerun-if-changed=rocksdb/
cargo:rerun-if-changed=snappy/

--- stderr
thread 'main' panicked at 'Unable to find libclang: "couldn\'t find any of [\'libclang.so\', \'libclang.so.*\', \'libclang-*.so\'], set the LIBCLANG_PATH environment variable to a path where one of these files can be found (skipped: [])"', libcore/result.rs:1009:5
note: Run with `RUST_BACKTRACE=1` for a backtrace.

builder for '/nix/store/8gwgvvbzpzsspl739r055fb7gm1fk2m2-electrs-0.4.2.drv' failed with exit code 101
error: build of '/nix/store/8gwgvvbzpzsspl739r055fb7gm1fk2m2-electrs-0.4.2.drv' failed
```
If I were installing this manually I would just set the environment variable with `export LIBCLANG_PATH = /nix/store/$path-to-libclang.so`. How can I do this from inside the nix expression across different versions of libclang?

### Steps to reproduce

Run nix-build on:
```
with import <nixpkgs> {};

rustPlatform.buildRustPackage rec {
  name = "electrs-${version}";
  version = "0.4.2";

  src = fetchFromGitHub {
    owner = "romanz";
    repo = "electrs";
    rev = "5f2d4289dcb98ef283725b3d12f8733a7b9e832b";
    sha256 = "1lqhrcyd8hdaja5k01a2banvjcbxxcwvb2p7zh05984fpzzs02gr";
  };

  cargoSha256 = "0v0cc62mx728cqfyz3x1bfh2436yiw2hkv58672j2f45cafcgp2h";

  nativeBuildInputs = [clang];

  meta = with stdenv.lib; {
    description = "An efficient re-implementation of Electrum Server in Rust ";
    homepage = https://github.com/romanz/electrs;
    maintainers = [ maintainers.tailhook ];
    platforms = platforms.all;
  };
}
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74-1.pvops.qubes.x86_64, Debian GNU/Linux, 9 (stretch)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(user): `"nixpkgs-19.03pre161900.61c3169a0e1"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52447
