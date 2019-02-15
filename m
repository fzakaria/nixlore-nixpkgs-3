From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC panic on darwin when building the static library of packages that depend on packages that link with libc++
Date: Fri, 15 Feb 2019 19:31:58 +0000
Message-ID: <55848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55848
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Note that [by default nixpkgs builds static Haskell libraries](https://github.com/NixOS/nixpkgs/blob/5ae048071d8a3385f2c4aff75947cc508c0b2641/pkgs/development/haskell-modules/generic-builder.nix#L34). When you `nix-build` a Haskell package on MacOS that depends on a package that specifies to link with libc++ (i.e. has the`extra-libraries: c++` cabal field) the build will fail due to a GHC panic that is triggered by a `ghc -staticlib ...` call.

This panic doesn't happen when using other tools than Nix, like the Haskell Platform for MacOS for example.

I also reported this issue upstream at [GHC ticket #16130](https://ghc.haskell.org/trac/ghc/ticket/16130). However, since this seems to be Nix specific, I also report it here so that we can notify the right people.

### Steps to reproduce

I created a very minimal reproducible test-case with more information and observations at:

https://github.com/basvandijk/macos-ghc863-panic

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55848
