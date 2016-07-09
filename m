From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] Rust: 1.9.0 -> 1.10.0
Date: Sat, 09 Jul 2016 20:55:54 +0000
Message-ID: <16807.c231555460@nixpkgs.nixlore.dev>
In-Reply-To: <16807@nixpkgs.nixlore.dev>
References: <16807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16807#issuecomment-231555460
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you look at an example package in the registry [0] there is a checksum. It should be possible to harvest the sha256 hash from there and create a derivation manually (instead of using the src=fetchurl sugar). 

Currently cargo build/fetch is used to fetch the dependencies and they are put into $out by setting `CARGO_HOME` [1]. I think it might be possible to loop through each folder in $CARGO_HOME/target/release, compute the store location - if store location available skip else create a derivation and send it to nix-daemon. At this point the dependency is already compiled so it would just copy the binary into a store location.

Then I don't know exactly how rustc/cargo find binaries, but there should be some environment variable like LIBRARY_PATH or LD_LIBRARY_PATH you can set.

This would be my (initial) approach, maybe you have a better idea?

It's not a trivial task anyhow - I'm already thinking about all the things I had't considered when writing this commnet =P - and the devel is in the details.

[0] https://github.com/rust-lang/crates.io-index/blob/master/2/an
[1] https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/fetch-cargo-deps#L18
