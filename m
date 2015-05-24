From: "Havvy" <Havvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `rustPlatform` builds Rust Twice at different versions
Date: Sun, 24 May 2015 12:25:24 +0000
Message-ID: <7969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7969
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building rustPlatform on my single core virtual machine took five and a half hours. Building the biggest part (rustc) took ~2 hours when I did it a couple weeks ago, so something seems off here. I actually built it twice since I created a new VM because I ran out of space - the second time I logged the output to a file:

https://gist.githubusercontent.com/Havvy/ea5b5c0000fff89f487f/raw/build-rust-platform.log

If you search for `Compiling AArch64RegisterInfo.cpp for Release build`, you'll find it's in the log twice. That file is from LLVM.

The first one is followed shortly by:

`make[5]: Entering directory '/tmp/nix-build-rustc-1.0.0-dev-g67433c1.drv-0/rust-67433c1/x86_64-unknown-linux-gnu/llvm/lib/Target/AArch64/TargetInfo'`.

The second one is followed shortly by:

`Entering directory '/tmp/nix-build-rustc-1.0.0.drv-0/rustc-1.0.0/x86_64-unknown-linux-gnu/llvm/lib/Target/AArch64/TargetInfo'`.

This tells me that rustc is being built twice - Once the official 1.0.0 release as requested, and once a random nightly that the Cargo package is tied to. This _really_ needs to be fixed, since it's doubling the time to build the package.

I did check to see if `cargo` is building under Release or Debug mode, and it is building under Release mode, so I'm assuming that it's using the official 1.0.0 release built Rust to compile, so that's not an issue, thankfully.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7969
