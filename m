From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 03 Nov 2017 06:34:02 +0000
Message-ID: <31150.c341630535@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-341630535
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can I try it out? I tried by just downloading the main file, and using it locally in my project with:
```
$ cat default.nix 
{ pkgs ? (import <nixpkgs> {})}:

let
  mkRustCrate = pkgs.callPackage ../rust-utils.nix { };
in

mkRustCrate rec {
  crateName = "hackeraudit-cli";
  version = "HEAD";

  src = builtins.filterSource (p: t:
      pkgs.lib.cleanSourceFilter p t &&
      baseNameOf p != "target" &&
      baseNameOf p != "rusty-tags.vi"
  )  ./. ;

} pkgs.rustc
```
However I'm getting:
```
$ nix-build 
these derivations will be built:
  /nix/store/v3j7nva7vdx7nlpsajxn0kyv2y604mbf-rust_hackeraudit-cli-HEAD.drv
building path(s) ‘/nix/store/2q41d8ciy85hjgpvbcdf08d53gn7ymmv-rust_hackeraudit-cli-HEAD’
unpacking sources
unpacking source archive /nix/store/v98dlw9h7byn5m1s0kfv900d751n9n4q-cli
source root is cli
patching sources
configuring
no configure script, doing nothing
building
Building src/main.rs
error[E0463]: can't find crate for `error_chain`
 --> src/main.rs:2:1
  |
2 | extern crate error_chain;
  | ^^^^^^^^^^^^^^^^^^^^^^^^^ can't find crate

error: aborting due to previous error

builder for ‘/nix/store/v3j7nva7vdx7nlpsajxn0kyv2y604mbf-rust_hackeraudit-cli-HEAD.drv’ failed with exit code 101
error: build of ‘/nix/store/v3j7nva7vdx7nlpsajxn0kyv2y604mbf-rust_hackeraudit-cli-HEAD.drv’ failed
```
so I'm not sure if it's a right approach.

Other than that it seems it currently does not support `sourceRoot`. I've added:
```
sourceRoot = (if lib.attrByPath ["sourceRoot"] null crate != null then crate.sourceRoot else null);
```
and it seems to do the job. With that fix I'm hitting the same problem as above in my packages that required `sourceRoot` support.

BTW. I've filled some issues about `generate-nix-pkg` itself: https://nest.pijul.com/pmeunier/nix-rust/discussions . I wonder if you've seen them.

Last, but not least, using this opportunity I'd like to say that @P-E-Meunier , you are my hero. Awesome work and thank you for reddit comments and pijul!
