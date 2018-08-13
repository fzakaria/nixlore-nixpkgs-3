From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: allow patches to fix Cargo.lock
Date: Mon, 13 Aug 2018 10:30:42 +0000
Message-ID: <44967.c412475474@nixpkgs.nixlore.dev>
In-Reply-To: <44967@nixpkgs.nixlore.dev>
References: <44967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44967#issuecomment-412475474
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I had to revert this again: https://github.com/NixOS/nixpkgs/pull/44967. We first need to fix checksums:

```console
$ ag -A400 'buildRustPackage' | grep patches
doc/languages-frameworks/rust.section.md:191-patches the derivation:
doc/languages-frameworks/rust.section.md:256-  `patches`, `postPatch`, `preConfigure` (in the case of a Rust crate,
pkgs/development/tools/rust/racer/default.nix:22-  patches = [
pkgs/development/tools/rust/rustup/default.nix:26-  patches = lib.optionals stdenv.isLinux [
pkgs/development/tools/git-series/default.nix:37-    description = "A tool to help with formatting git patches for review on mailing lists";
pkgs/development/compilers/rust/cargo.nix:13-  inherit version src patches;
pkgs/tools/networking/gnirehtet/default.nix:29-  patches = [
pkgs/tools/misc/parallel-rust/default.nix:16-  patches = [ ./fix_cargo_lock_version.patch ];
pkgs/applications/altcoins/parity/parity.nix:19-  inherit cargoSha256 patches;
```

It is also a bit tricky, if dynamic patches are used because then the fixed output derivation breaks:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/rust/racer/default.nix#L23

Since this is quite non-obivious should a patch phase for the Cargo.lock file called differently?
