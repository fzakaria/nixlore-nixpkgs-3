From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add further targets to rustc?
Date: Wed, 13 Sep 2023 22:47:58 +0000
Message-ID: <70238.c1718410576@nixpkgs.nixlore.dev>
In-Reply-To: <70238@nixpkgs.nixlore.dev>
References: <70238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70238#issuecomment-1718410576
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been struggling through trying to using the nix packaging tools to build a `no_std` project for cargo's `riscv32imc-unknown-none-elf` target (toying around with <https://github.com/esp-rs/esp-wifi> for the esp32c3). I'm on an `aarch64-darwin` host.

It builds fine using a rustup-managed cargo, or if I just use oxalica to provide a devshell. It would be nice to get this working with the standard nix tooling (`buildRustPackage`) as well!

I've already added the `compiler_builtins` and such dependencies to `Cargo.toml` [as described here](https://discourse.nixos.org/t/build-rust-app-using-cargos-build-std-feature-with-naersk-fails-because-rust-src-is-missing/13161/4?u=n8henrie).

Using my attempt at the recommended cross-compile setup (and oxalica to provide a nightly with the target in question):
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    rust-overlay,
  }: let
    inherit (nixpkgs) lib;
    systems = ["aarch64-darwin" "x86_64-linux" "aarch64-linux"];
    systemClosure = attrs:
      builtins.foldl' (acc: system:
        lib.recursiveUpdate acc (attrs system)) {}
      systems;
  in
    systemClosure (
      system: let
        inherit ((builtins.fromTOML (builtins.readFile ./Cargo.toml)).package) name;
        pkgs = import nixpkgs {
          inherit system;
          overlays = [(import rust-overlay)];
        };
        pkgsCross = import nixpkgs {
          inherit system;
          crossSystem =
            nixpkgs.lib.systems.examples.riscv32-embedded
            // {
              rustc.config = "riscv32imc-unknown-none-elf";
            };
        };
        toolchain =
          (
            pkgs.rust-bin.fromRustupToolchainFile ./rust-toolchain.toml
          )
          .overrideAttrs {auditable = false;};
        rustPlatform =
          pkgsCross.makeRustPlatform
          {
            cargo = toolchain;
            rustc = toolchain;
          };
      in {
        packages.${system} = {
          default = pkgs.callPackage ./. {inherit name rustPlatform;};
        };
      }
    );
}
```
Where my `default.nix` is
```nix
{
  rustPlatform,
  name,
}: (rustPlatform.buildRustPackage
  {
    inherit name;
    src = ./.;
    cargoLock = {
      lockFile = ./Cargo.lock;
      outputHashes = {
        "esp-wifi-0.1.0" = "sha256-EFA3JepMP1LuXCnYOL6L1x6gJF2K4coXGOIjUUrXHso=";
      };
    };
    auditable = false;
  })
```
the build fails with
```console
$ nix build
$ nix build
error: builder for '/nix/store/175n87lzbv94ggqsq7k1imiznnkva39n-http-client-riscv32-none-elf.drv' failed with exit code 101;
       last 10 log lines:
       >    Compiling atomic-waker v1.1.1
       > error[E0432]: unresolved import `core::sync::atomic::AtomicUsize`
       >   --> /private/tmp/nix-build-http-client-riscv32-none-elf.drv-0/cargo-vendor-dir/atomic-waker-1.1.1/src/lib.rs:21:5
       >    |
       > 21 | use core::sync::atomic::AtomicUsize;
       >    |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ no `AtomicUsize` in `sync::atomic`
       >
       > For more information about this error, try `rustc --explain E0432`.
       > error: could not compile `atomic-waker` (lib) due to previous error
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/175n87lzbv94ggqsq7k1imiznnkva39n-http-client-riscv32-none-elf.drv'.
```
Adding `CARGO_BUILD_RUSTFLAGS = "-Z build-std=core";` doesn't help.

I'm not sure why using `buildRustPackage` breaks things here, I assume it's something about the `build-std` issues that have been mentioned? It seems like this would probably "just work" if I could pass / override `CARGO_BUILD_TARGET` and just use the infra from oxalica. I suppose I could probably just roll my own `runCommandLocal` but that certainly doesn't seem like the "right" way.

I've omitted the rust code for brevity, as this comment is long enough as is, but happy to provide if anyone wants.
