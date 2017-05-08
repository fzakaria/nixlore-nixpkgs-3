From: "javgh" <javgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Go compiler is built using clang, but buildGoPackage function then uses gcc, which can clash
Date: Mon, 08 May 2017 21:03:38 +0000
Message-ID: <25626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25626
X-GitHub-Login: javgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The NixOS go package uses clang while building the compiler. When that go compiler later is used to compile go programs which make use of C bindings the go compiler will also invoke a C compiler. It seems that this C compiler needs to match the one that was used at build time. If one uses ``stdenv.mkDerivation`` or ``buildGoPackage`` one gets gcc instead, which leads to failed builds in some cases.

### Steps to reproduce

I have an example Go package over here: https://github.com/javgh/nixpkgs/blob/master/pkgs/applications/altcoins/go-ethereum.nix .
For that expression I manually set CC to clang to make it work. Removing that preBuild step leads to a vanilla ``buildGoPackage`` environment with gcc and the build fails.

Tweaking CC in the package directly works for me, but it would probably make more sense to set this correctly already in ``buildGoPackage``. I'm pretty new to NixOS, so I haven't yet attempted to do that myself.

## Technical details

* System: 17.09pre106916.c5badb123a (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: 17.09pre106916.c5badb123a
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25626
