From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [18.03]: rustc fails to compile
Date: Sat, 14 Apr 2018 19:21:07 +0000
Message-ID: <38834.c381353676@nixpkgs.nixlore.dev>
In-Reply-To: <38834@nixpkgs.nixlore.dev>
References: <38834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38834#issuecomment-381353676
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it does not solve this bug, you can use this setup as a workaround:

in `configuration.nix`:
```
{ config, lib, ... }:

let

# import mozilla's overlay
mozilla-overlay = import (fetchTarball "https://github.com/mozilla/nixpkgs-mozilla/archive/master.tar.gz");
mozilla = import <nixpkgs> { overlays = [ mozilla-overlay ]; };

in
{

environment.systemPackages = with pkgs; [
  mozilla.latest.rustChannels.nightly.rust
]

```
To use rust from [mozilla's overlay](https://github.com/mozilla/nixpkgs-mozilla/blob/master/rust-overlay.nix).

You will need to add `environment.variables.CMAKE_PREFIX_PATH="${pkgs.zlib.out}:${pkgs.zlib.dev}";`
for cargo to be able to build some packages, and
`environment.variables.RUST_SRC_PATH="${mozilla.latest.rustChannels.nightly.rust-src}/lib/rustlib/src/rust/src";`
to have racer find rust sources if you need it for your editor.
