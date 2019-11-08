From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: init at 0.2.0
Date: Fri, 08 Nov 2019 01:58:47 +0000
Message-ID: <68279.c551349610@nixpkgs.nixlore.dev>
In-Reply-To: <68279@nixpkgs.nixlore.dev>
References: <68279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68279#issuecomment-551349610
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @timokau mentioned, this does seem to build fine on stable.
Just tested with the nixpkgs mozilla overlay in a pure nix shell locally with 1.39.0.
e.g.
``` nix
with import <nixpkgs> {};
let
  inherit (stdenv) lib;
  moz_overlay = import (builtins.fetchTarball https://github.com/mozilla/nixpkgs-mozilla/archive/master.tar.gz);
  pkgs = import <nixpkgs> { overlays = [ moz_overlay ]; };
in
  stdenv.mkDerivation {
    name = "rust-env";
    buildInputs = with pkgs; [
        # Additional Dependencies
        (pkgs.latest.rustChannels.stable.rust.override { extensions = [ "rust-src" "rust-std" "rustfmt-preview" "clippy-preview" ]; })
        pkgconfig
        openssl
      ];
    }
```
We should be good to go once 1.39.0 is built on hydra.
Just note the latest version is `0_5_0`, rather than e.g. `0.5.0`.
