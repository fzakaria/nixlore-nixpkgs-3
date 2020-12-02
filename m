From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc with musl target
Date: Wed, 02 Dec 2020 22:18:53 +0000
Message-ID: <71195.c737529926@nixpkgs.nixlore.dev>
In-Reply-To: <71195@nixpkgs.nixlore.dev>
References: <71195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71195#issuecomment-737529926
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. The examples above actually use buildRustPackage since the `fd` derivation I'm overriding is using buildRustPackage. But here's another example with a package that's defined in the example file itself:
```
with import <nixpkgs> {
  overlays = [
    (self: super: {
      mypackage = self.rustPlatform.buildRustPackage {
        pname = "mypackage";
        version = "1.0.0";
        src = ./.;
        cargoSha256 = "...";
        CARGO_TARGET_X86_64_UNKNOWN_LINUX_MUSL_LINKER = "${self.buildPackages.llvmPackages_10.lld}/bin/lld";
      };
    })
  ];
};

pkgsStatic.mypackage
```
And yes, rustc for the musl target is not in the binary cache, so you'll have to build that locally.
If you _really_ need to use nixpkgs-mozilla, you have to somehow tell it to give you a rust compiler with the x86_64-unknown-linux-musl target. I have no idea how to do that.

By the way: Under the hood pkgsStatic evaluates nixpkgs with a crossSystem parameter. This should be mostly equivalent:
```
let
  lib = import <nixpkgs/lib>;
  pkgs = import <nixpkgs> {
    crossOverlays = [ (import <nixpkgs/pkgs/top-level/static.nix>) ];
    crossSystem = {
      isStatic = true;
      config = "x86_64-unknown-linux-musl";
    };
    overlays = [
      (self: super: {
        mypackage = self.rustPlatform.buildRustPackage {
          pname = "mypackage";
          version = "1.0.0";
          src = ...;
          cargoSha256 = "...";
          CARGO_TARGET_X86_64_UNKNOWN_LINUX_MUSL_LINKER = "${self.buildPackages.llvmPackages_10.lld}/bin/lld";
        };
      })
    ];
  };
in
  pkgs.mypackage
```
