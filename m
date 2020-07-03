From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: found duplicate version of package
Date: Fri, 03 Jul 2020 15:40:38 +0000
Message-ID: <30742.c653601284@nixpkgs.nixlore.dev>
In-Reply-To: <30742@nixpkgs.nixlore.dev>
References: <30742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30742#issuecomment-653601284
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To ensure that cargo downloads all the dependencies in a reproducible manner, `cargo-vendor` is used as an in between step (which is also why you need to specify a `cargoSha256` in the derivation). 

However `cargo-vendor` is currently unable to vendor dependencies if the same version of crate is needed but from different source (e.g. crates.io and github.com). If your build  fails with aforementioned error, that just means that the project you are trying to build does not support vendoring (given cargo-vendor's limitations/bugs atm), which in many cases is something that can be patched by using the same source throughout. Just remember to use the `cargoPatches` attribute instead of `patches`.

[Here](https://gitlab.w3f.tech/florian/w3fpkgs/-/blob/master/pkgs/parity-polkadot/cargo-vendor.patch) is for example what I do to fix vendoring for Parity polkadot.
