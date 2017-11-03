From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 03 Nov 2017 07:35:55 +0000
Message-ID: <31150.c341637289@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-341637289
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  If you call it with generate-nix-pkg --source ./.., it will copy it.

Oh, I see.

Anyway, I think I got it.

I've created a simple nix-shell script to try it out (`deps.nix` is output of `generate-nix-pkg`):
```
$ cat shell.nix 
{  pkgs ? (import <nixpkgs> {})}:
let
  deps = import ./deps.nix;
in
pkgs.runCommand "dummy" rec {
  buildInputs = [ (deps.hackeraudit_cli_0_1_0 pkgs.rustc) ];
} ""
```
It worked beautifully for a moment (dependencies getting build) and then I've hit a problem with `crc` package:
```
building path(s) ‘/nix/store/vg4fx2fncg6dqh2wq67bllmnc77l5sna-rust_crc-1.5.0’                                                    
unpacking sources
unpacking source archive /nix/store/1wrgcxrbkm75r40zk9r1h4hjmd49a1ha-crc-1.5.0.tar.gz                                            
source root is crc-1.5.0.tar.gz                                                                                                  
patching sources                                                                                                                 
configuring                                                                                                                      
no configure script, doing nothing
building                                                                                                                          Building src/lib.rs (crc)      
 Running  rustc --crate-name crc src/lib.rs --crate-type lib -C opt-level=3 -C metadata=0fba8bfddb -C extra-filename=-0fba8bfddb 
 --cfg feature="std" --out-dir target/deps --emit=dep-info,link -L dependency=target/deps  --extern build_const=/nix/store/5hd3hz
xgkri5gij6iyh8r0phd3mn0vm8-rust_build_const-0.2.0/libbuild_const-58ad74b56e.rlib --extern crc_core=/nix/store/bdxgjl5pyxmzs53kjmf
hnlkl5wq7jp0b-rust_crc-core-0.1.0/libcrc_core-a43d476d9a.rlib --cap-lints allow
error: couldn't read "/tmp/nix-build-rust_crc-1.5.0.drv-0/crc-1.5.0.tar.gz/target/build/crc.out/crc32_constants.rs": No such file
 or directory (os error 2)      
 --> src/crc32.rs:8:1           
  |                             
8 | build_const!("crc32_constants");                            
  | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  |
  = note: this error originates in a macro outside of the current crate

builder for ‘/nix/store/nhixrj3yaszn8lpv54ls14szr6lkl47l-rust_crc-1.5.0.drv’ failed with exit code 101
```
but I guess it's a problem with `built_const!` macro, paths etc. Will investigate tomorrow / on the weekend. Thanks for help!
