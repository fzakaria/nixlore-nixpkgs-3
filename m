From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Cross-Compiler doesn't build
Date: Sat, 01 Feb 2020 12:33:49 +0000
Message-ID: <68804.c581026053@nixpkgs.nixlore.dev>
In-Reply-To: <68804@nixpkgs.nixlore.dev>
References: <68804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68804#issuecomment-581026053
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko Thank you, this works. In case anyone else is interested, this got me started:
```nix
let
  moz_overlay = import (builtins.fetchTarball https://github.com/mozilla/nixpkgs-mozilla/archive/master.tar.gz);
  nixpkgs = import <nixpkgs> { overlays = [ moz_overlay ]; };
in
  with nixpkgs;
  stdenv.mkDerivation {
    name = "moz_overlay_shell";
    buildInputs = [
      (nixpkgs.latest.rustChannels.nightly.rust.override {
          targets = [
            "armv7-unknown-linux-gnueabihf"
          ];
      })
    ];
  }
```
