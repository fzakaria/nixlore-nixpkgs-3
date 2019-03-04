From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustCrate: tera build fails because of `CARGO_MANIFEST_DIR`
Date: Mon, 04 Mar 2019 08:28:05 +0000
Message-ID: <56808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56808
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Building [tera](https://github.com/Keats/tera) with `buildRustCrate` (see [default.nix](https://gist.github.com/kolloch/7e1ecab0d8c34ee4f01bc62061ce4d26)) fails with this error:
```
Building src/lib.rs (tera)
Running rustc --crate-name tera src/lib.rs --crate-type lib -C opt-level=3 -C codegen-units=1 --edition 2018 -C metadata=40553749f4 -C extra-filename=-40553749f4 --cfg feature="default" --out-dir target/lib --emit=dep-info,link -L dependency=target/deps --extern chrono=/nix/store/c18p1n4hb27mnilxvf94asvjdfp2bi10-rust_chrono-0.4.6/lib/libchrono-09dde478d4.rlib --extern serde_json=/nix/store/ya6fs9a8prdb2qiisa0yw0app7j4z141-rust_serde_json-1.0.36/lib/libserde_json-cd7bea1bda.rlib --extern url=/nix/store/vqlrwpxjk6cc3gixc0g1gaf4ych45hmc-rust_url-1.7.2/lib/liburl-db12db7fad.rlib --extern v_htmlescape=/nix/store/227lfnyxdn7x685n93q1lhffnh66890x-rust_v_htmlescape-0.4.2/lib/libv_htmlescape-8ce54d4c75.rlib --extern regex=/nix/store/z948dipmsya4i8dnflgzpbzfnf8xcr3v-rust_regex-1.1.0/lib/libregex-f06dc7b9a6.rlib --extern humansize=/nix/store/b9jiggg3xp46l2xqxsh96sgyyri16k4s-rust_humansize-1.1.0/lib/libhumansize-dedce6431a.rlib --extern slug=/nix/store/xd8zlnpaahkhb1n90vyjddflc7p92n5v-rust_slug-0.1.4/lib/libslug-783298ecfa.rlib --extern serde=/nix/store/268im1y6sgbgfd24x6h38vq97nj6bkj0-rust_serde-1.0.84/lib/libserde-ebe0fa7e1b.rlib --extern pest_derive=/nix/store/ly2idb666jhvs7jbrjws24c52b0cfldf-rust_pest_derive-2.1.0/lib/libpest_derive-4db5602a4b.so --extern unic_segment=/nix/store/x9czvxni8lwn3lj18mymjyixkahm0fvn-rust_unic-segment-0.8.0/lib/libunic_segment-53505bb194.rlib --extern pest=/nix/store/l6xrda2k9faaf3sivxac8snjg2nw1z81-rust_pest-2.1.0/lib/libpest-c78355f0ee.rlib --extern lazy_static=/nix/store/gfiiaympzw2lxkz1409b4fd7vlp08c4c-rust_lazy_static-1.3.0/lib/liblazy_static-f5a6453b2b.rlib --extern globwalk=/nix/store/8h23dzfzq6f2abk3d4fvj4psxaijqzxn-rust_globwalk-0.7.0/lib/libglobwalk-65f6526579.rlib --cap-lints allow --color always
error: couldn't read src/parser/./src/parser/tera.pest: No such file or directory (os error 2)
  --> src/parser/mod.rs:13:10
   |
13 | #[derive(Parser)]
   |          ^^^^^^

error: aborting due to previous error
```
Basically, [this code](https://github.com/Keats/tera/blob/3c3ff3a74fb976a2f007fc3d7d590e4333638322/src/parser/mod.rs#L14)
```rust
#[derive(Parser)]
#[grammar = "parser/tera.pest"]
pub struct TeraParser;
```
will call the "pest" derive and that will construct the incorrect path shown above.

This can be fixed by making `CARGO_MANIFEST_DIR` absolute. This is the correct thing to do because cargo also passes an absolute path here. See https://github.com/NixOS/nixpkgs/pull/56778

### Steps to reproduce

1. Download [default.nix](https://gist.github.com/kolloch/7e1ecab0d8c34ee4f01bc62061ce4d26)
2. Make sure the channel '<nixos-unstable>' points to a recent unstable version: `nixos-unstable https://nixos.org/channels/nixos-unstable`
3. Build with `nix build`

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.25, NixOS, 18.09.2267.8c2447fdee1 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2292.4c0be408155, nixos-18.03-18.03.133402.cb0e20d6db9, nixos-unstable-19.09pre171582.26d8a8c0eb2"`
 - channels(peter): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56808
