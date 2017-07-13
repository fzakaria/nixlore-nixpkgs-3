From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Strange aws-sdk-cpp rpath-fu leads to huge Nix closures
Date: Thu, 13 Jul 2017 01:24:11 +0000
Message-ID: <27348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27348
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is primarily for @edolstra, unless anyone else can figure out what's going on.

A few months ago, [these lines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/aws-sdk-cpp/default.nix#L54-L56) were added to the `aws-sdk-cpp` expression:

```nix
{
  NIX_LDFLAGS = lib.concatStringsSep " " (
    (map (pkg: "-rpath ${lib.getOutput "lib" pkg}/lib"))
    [ curl openssl zlib stdenv.cc.cc ]);
}
```

That means that every generated library for `aws-sdk-cpp` gets an rpath entry pointing at `stdenv.cc.cc`, which is `gcc` on Linux and `clang` on Darwin. This means that when the Nix (the package manager, not the generic notion) build depends on `aws-sdk-cpp`, its closure now includes `clang` on Darwin, which brings in LLVM and brings the Nix install tarball up to 170MB.

@edolstra do you recall what you were aiming for with that rpath thingy there? I want to take it out but I don't want to change stuff I don't understand.

I'm also not sure why I'm not seeing this on official Nix builds on Hydra, since they seem to be pinned to 17.03 which had the change.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27348
