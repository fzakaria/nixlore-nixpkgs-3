From: "NCrashed" <NCrashed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup not patchelfing all its downloaded binaries
Date: Tue, 09 Oct 2018 17:37:22 +0000
Message-ID: <47374.c428282730@nixpkgs.nixlore.dev>
In-Reply-To: <47374@nixpkgs.nixlore.dev>
References: <47374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47374#issuecomment-428282730
X-GitHub-Login: NCrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a workaround, setting `LD_LIBRARY_PATH` that points to `libstdc++.so.6`. Here my `shell.nix` to work with `wasm-pack`:
``` nix
with import <nixpkgs> {};
let src = fetchFromGitHub {
      owner = "mozilla";
      repo = "nixpkgs-mozilla";
      rev = "b9c99d043b1cb55ee8c08265223b7c35d687acb9";
      sha256 = "0akyhdv5p0qiiyp6940k9bvismjqm9f8xhs0gpznjl6509dwgfxl";
   };
in
with import "${src.out}/rust-overlay.nix" pkgs pkgs;
pkgs.stdenv.mkDerivation rec {
  name = "dev-env";
  buildInputs = with pkgs; [
    #latest.rustChannels.nightly.rust
    rustup

    # Other packages
    pkgconfig
    openssl
    git
    nodejs-8_x 
  ];
  LD_LIBRARY_PATH="${stdenv.cc.cc.lib}/lib64:$LD_LIBRARY_PATH";
}
```
