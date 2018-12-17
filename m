From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LIBCLANG_PATH environment variable from inside .nix expression
Date: Mon, 17 Dec 2018 22:16:27 +0000
Message-ID: <52447.c448019607@nixpkgs.nixlore.dev>
In-Reply-To: <52447@nixpkgs.nixlore.dev>
References: <52447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52447#issuecomment-448019607
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Import some variant of `llvmPackages` (such as the default `llvmPackages`, or `llvmPackages_7`, `llvmPackages_6`, `llvmPackages_5`, etc), then, inside your expression:
```nix
buildRustPackage rec {
  name = "foobar-${version}";
  version = "0.1.0";
  src = lib.cleanSource ./.;

  # Needed so bindgen can find libclang.so
  LIBCLANG_PATH="${llvmPackages.libclang}/lib";

  buildInputs = [ stdenv.cc.libc systemd libftdi1 ];
  cargoSha256 = "12mv4hl35grp6xawr3i29w7p1k8v0gaai5slakxvr4g4npci52hg";
```
If you make your expression take an `llvmPackages` parameter explicitly, then you can override the parameter with `callPackage` at some other call site, e.g.
```nix
# release.nix
with import <nixpkgs> {};

{
   my_project = pkgs.callPackage ./default.nix { llvmPackages = llvmPackages_5; };
}
```
This is from a private project of mine that uses `bindgen` for `libftdi1` -- it's necessary for `bindgen` to find `libclang.so`, but it should work. Note that if you are using `bindgen` you will also absolutely have to pass `NIX_CFLAGS_COMPILE` from the build environment to the build script, otherwise, bindgen will be unable to find the location of header files to import (they must be passed into the environment after the necessary `/nix/store` paths have been resolved by the evaluator). For example, my `build.rs` looks something like
```rust
extern crate bindgen;

use std::env;
use std::path::PathBuf;

fn main() {
    println!("cargo:rustc-link-lib=ftdi1");

    // TODO FIXME: make optional
    let nix_cflags = env::var("NIX_CFLAGS_COMPILE").unwrap();
    let bindings = bindgen::Builder::default()
        .header("libftdi1/ftdi.h")
        .clang_args(nix_cflags.split(" "))
        .generate()
        .expect("Unable to generate bindings");

    // Write the bindings to the $OUT_DIR/bindings.rs file.
    let out_path = PathBuf::from(env::var("OUT_DIR").unwrap());
    bindings
        .write_to_file(out_path.join("ftdi_bindings.rs"))
        .expect("Couldn't write bindings!");
}
```
