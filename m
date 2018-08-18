From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustpackage: failed to load source for a dependency on $x
Date: Sat, 18 Aug 2018 18:37:42 +0000
Message-ID: <44465.c414078144@nixpkgs.nixlore.dev>
In-Reply-To: <44465@nixpkgs.nixlore.dev>
References: <44465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44465#issuecomment-414078144
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just encountered this bug when trying to package rls.
The problem is the following:
fetchcargo completely discards the output of cargo vendor:
https://github.com/NixOS/nixpkgs/blob/48e5fbe8eeddf9fbe1fca3c9ee0e5fd5ac1bafb0/pkgs/build-support/rust/fetchcargo.nix#L26
and its output is "recomputed" in buildRustPackage later:
https://github.com/NixOS/nixpkgs/blob/48e5fbe8eeddf9fbe1fca3c9ee0e5fd5ac1bafb0/pkgs/build-support/rust/default.nix#L64-L71
but when there is a git dependency in the crate, the output of cargo vendor is more complicated:
```toml
[source.crates-io]
replace-with = "vendored-sources"

[source."https://github.com/rust-lang/cargo"]
git = "https://github.com/rust-lang/cargo"
rev = "008c3690846798d678f4a0a45ee46cc9ff6dc90f"
replace-with = "vendored-sources"

[source.vendored-sources]
directory = "/tmp/rls/vendor"
```
so we need the real output of cargo vendor.
This is easy: just have fetchcargo do something like 
```sh
mkdir $out
cargo vendor $out/vendor > $out/config
```
to save the precious config and then have buildRustPackage use this config.

The main problem is that it would change the cargoSha256 of the whole world. So I wonder if this is acceptable.

cc rust maintainers @madjar @cstrahan @wizeman @globin @havvy @wkennington
