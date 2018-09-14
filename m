From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.27 -> 1.29
Date: Fri, 14 Sep 2018 14:29:30 +0000
Message-ID: <46647.rc217732445@nixpkgs.nixlore.dev>
In-Reply-To: <46647.rc217719415@nixpkgs.nixlore.dev>
References: <46647@nixpkgs.nixlore.dev> <46647.rc217719415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46647#discussion_r217732445
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
> @@ -28,6 +28,9 @@ rustPlatform.buildRustPackage rec {
>  
>    LIBGIT2_SYS_USE_PKG_CONFIG=1;
>  
> +  # fixes: the cargo feature `edition` requires a nightly version of Cargo, but this is the `stable` channel

Hum this is a puzzle. They build with stable: https://travis-ci.org/rust-lang/cargo/jobs/428486115#L685-L690
but if I uncomment this line, I get:
```
building
/tmp/nix-build-cargo-1.29.0.drv-0/rustc-1.29.0-src/src/tools/cargo /tmp/nix-build-cargo-1.29.0.drv-0/rustc-1.29.0-src/src
Running cargo build --release
error: failed to parse manifest at `/tmp/nix-build-cargo-1.29.0.drv-0/rustc-1.29.0-src/src/tools/clippy/Cargo.toml`

Caused by:
  the cargo feature `edition` requires a nightly version of Cargo, but this is the `stable` channel
builder for '/nix/store/8z2nqw2x302mcbixsca73d4qazyfq7ys-cargo-1.29.0.drv' failed with exit code 101
```
and indeed in the source tarball the file `rustc-1.29.0-src/src/tools/clippy/Cargo.toml` starts with 
```
cargo-features = ["edition"]
```
and this feature is indeed unstable: https://github.com/rust-lang/cargo/commit/56ee6204de6da133e1c0e5064dfb24065dc41ff7

So I don't know what happens here.
