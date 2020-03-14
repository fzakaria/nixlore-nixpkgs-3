From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargo: handle custom Cargo.lock patchfiles with validation
Date: Sat, 14 Mar 2020 21:27:08 +0000
Message-ID: <80262.c599136807@nixpkgs.nixlore.dev>
In-Reply-To: <80262@nixpkgs.nixlore.dev>
References: <80262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80262#issuecomment-599136807
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably broke `rdedup`: https://hydra.nixos.org/build/113938557
I tried updating `cargoSha256` but it fails with this weird error:
```
error: failed to run custom build command for `rust-lzma v0.2.1`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/rust-lzma-b6077171679ca2f8/build-script-build` (exit code: 101)
--- stderr
thread 'main' panicked at 'Could not find liblzma using pkg-config', /build/rdedup-3.1.1-vendor/rust-lzma/build.rs:10:3
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace.

warning: build failed, waiting for other jobs to finish...
error: build failed
builder for '/nix/store/30ryms2dk7yy9j66b67n74l89n15afg0-rdedup-3.1.1.drv' failed with exit code 101
error: build of '/nix/store/30ryms2dk7yy9j66b67n74l89n15afg0-rdedup-3.1.1.drv' failed
```
