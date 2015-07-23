From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cargo Build is broken
Date: Thu, 23 Jul 2015 20:38:32 +0000
Message-ID: <8966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8966
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman

~~Could you clarify the steps for building a rust package?
I'd expect the following to work with nix-build, but I don't know how to find out the correct depsSha255 and specifying a wrong produces an error.~~
```
with import <nixpkgs> {};

rustPlatform.buildRustPackage {
  name = "duck";
  buildInputs = [
    cargoSnapshot.cargo
    rustPlatform.rustc
    openssl
    cmake
    zlibStatic
  ];
  depsSha256 = "0g420cbqpknhl61a4mpk3bbia8agf657d9vzzcqr338lmni80qzx";
}
```
EDIT:
oh I just noticed that it's actually cargo failing (http://hydra.nixos.org/build/23927558)
~~I guess this is caused by removing leaveDotGit from cargo~~

Nope, failing with that, too, in:
https://github.com/NixOS/nixpkgs/blob/142400b8d5f2d05506df38d9212d91ab0eca8fc5/pkgs/build-support/rust/default.nix#L47

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8966
