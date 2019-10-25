From: "samhug" <samhug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build Cargo.nix fails
Date: Fri, 25 Oct 2019 23:21:51 +0000
Message-ID: <57379.c546542376@nixpkgs.nixlore.dev>
In-Reply-To: <57379@nixpkgs.nixlore.dev>
References: <57379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57379#issuecomment-546542376
X-GitHub-Login: samhug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the following should work without installing my overlay.
```
$ mkdir evcxr_jupyter
$ cd evcxr_jupyter

$ wget https://raw.githubusercontent.com/samhug/nixos-overlay/6e11e1a01d4f2ba61408494e1fde73e5dde891e7/pkgs/evcxr_jupyter/Cargo.nix
$ wget https://raw.githubusercontent.com/samhug/nixos-overlay/6e11e1a01d4f2ba61408494e1fde73e5dde891e7/pkgs/evcxr_jupyter/crates-io.nix
$ wget https://raw.githubusercontent.com/samhug/nixos-overlay/6e11e1a01d4f2ba61408494e1fde73e5dde891e7/pkgs/evcxr_jupyter/default.nix

$ nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'

$ ./result/bin/evcxr_jupyter --help
```
I bumped the version in my overlay prematurely without fully testing it. The above references the older version that's been working for me.

The way I came up with that is by running the following
```
$ git clone https://github.com/google/evcxr.git
$ cd evcxr
$ git checkout v0.3.5

$ cargo generate-lockfile
$ nix-shell -p carnix --command 'carnix generate-nix --src ./.'
```
Then I took the generated `Cargo.nix` and `crates-io.nix` and using existing rust packages in nixpkgs as examples created the `default.nix` file.
```nix
{ callPackage, fetchFromGitHub, pkgconfig, buildRustCrateHelpers, defaultCrateOverrides, zeromq }:
with buildRustCrateHelpers;
let
  evcxr-src = fetchFromGitHub {
    owner = "google";
    repo = "evcxr";
    rev = "f375d872bb8560117780e7b9b83e9692e2cebb0e";
    sha256 = "19yaamv10dzgknjpwsilxd0s2hq60qxgjlcwsvvz63cxr6q3mjbh";
  };

  cratesIO = callPackage ./crates-io.nix {};

  _crates = callPackage ./Cargo.nix { inherit cratesIO; };

  evcxr_jupyter = (_crates.evcxr_jupyter {}).override {
    crateOverrides = defaultCrateOverrides // {
      evcxr = attrs: { src = evcxr-src; };
      evcxr_jupyter = attrs: { src = evcxr-src; };
      zmq-sys = attrs: { buildInputs = [ zeromq pkgconfig ]; };
    };
  };
in
  evcxr_jupyter
```
The overrides were what I struggled with. The derivation that `carnix` generates doesn't fetch the source of the crate you're building so you have to override the derivation and insert the source. Based on the error messages I was getting and looking at other rust packages in nixpkgs I found out I also needed to override the `zmq-sys` crate and add the `zeromq` and `pkgconfig` build dependencies.
