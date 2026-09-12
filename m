From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add further targets to rustc?
Date: Sat, 12 Sep 2026 14:47:15 +0000
Message-ID: <70238.c5646605345@nixpkgs.nixlore.dev>
In-Reply-To: <70238@nixpkgs.nixlore.dev>
References: <70238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70238#issuecomment-5646605345
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds fine using a rustup-managed cargo, or if I just use oxalica to provide a devshell. It would be nice to get this working with the standard nix tooling (buildRustPackage) as well!

Followup for anyone interested, I got a no_std embedded project compiling with just nixpkgs (no e.g. oxalica, fenix) for avr: <https://github.com/n8henrie/attiny85-relay/commit/27b29e8dfeff4b671f24d348eb253d53d1d3298f> and esp32c3: <https://github.com/n8henrie/esp32c3-rust-mqtt/commit/5f4359f382e5d575bdfd21f2cb38763bed7412d0>

The pattern I'm using ensuring to set `RUSTC_BOOTSTRAP = "1";` and:
```nix
pkgs.callPackage ./package.nix { rustPlatform = pkgs.callPackage ./rustplatform-with-src.nix { }; };
```
[rustplatform-with-src.nix](https://github.com/n8henrie/esp32c3-rust-mqtt/blob/master/rustplatform-with-src.nix)
```nix
# https://github.com/NixOS/nixpkgs/issues/393680
{
  cargo,
  makeRustPlatform,
  wrapRustcWith,
  rustc-unwrapped,
  rustPlatform,
  symlinkJoin,
}:
makeRustPlatform {
  inherit cargo;
  rustc = wrapRustcWith {
    inherit rustc-unwrapped;
    sysroot = symlinkJoin {
      name = "rust-${rustc-unwrapped.version}-sysroot-with-src";
      paths = [ rustc-unwrapped ];
      postBuild = ''
        mkdir -p $out/lib/rustlib/src/rust
        ln -s ${rustPlatform.rustLibSrc} $out/lib/rustlib/src/rust/library
      '';
    };
  };
}
```
Seems to be working well so far, though still requires the painful dance of pinning all the rust compiler inputs in `dev-dependencies` every time the compiler updates.
