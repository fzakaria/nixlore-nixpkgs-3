From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustPlatform` builds Rust Twice at different versions
Date: Sun, 24 May 2015 12:53:12 +0000
Message-ID: <7969.c105012064@nixpkgs.nixlore.dev>
In-Reply-To: <7969@nixpkgs.nixlore.dev>
References: <7969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7969#issuecomment-105012064
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Havvy,

The default `rustPlatform` includes `rustc-1.0.0` (the stable rust compiler) and `cargo`.

However, if you use the default platform then Nix needs to build or fetch two versions of `rustc` because `cargo`, which is also written in rust, cannot be built with the stable rust compiler: it needs to be built with `rustcMaster` instead.

Notice how in your log, one of the derivations that is going to be built is `rustc-1.0.0.drv` (the stable rust), while the other one is `rustc-1.0.0-dev-g67433c1.drv` (the `-dev` version, from git commit `67433c1`). There aren't two `rustc-1.0.0` derivations nor two `rustc-1.0.0-dev-*` derivations, just one of each.

If you really want to compile only 1 version of Rust, then you can use the unstable rust platform instead: in this case, only the unstable rust (i.e. `rustcMaster` aka `rust-1.0.0-dev-*`) will be built.

The attribute name of the unstable rust platform is `rustUnstable`, so you can just use that name instead of `rustPlatform`, or you can do something like:
``` nix
myPackage = callPackage ../xxx/myPackage {
  rustPlatform = rustUnstable;
}
```
... and then use `rustPlatform` as usual in your package.

Or, if you are using a `.nix` file in your project, you can do something like:
``` nix
let

  pkgs = import <nixpkgs> {}; 

  rustPlatform = pkgs.rustUnstable;

in

with pkgs;

rustPlatform.buildRustPackage {
  name = "xxx";

  src = ...;

  depsSha256 = "yyy";

  ...
}
```
