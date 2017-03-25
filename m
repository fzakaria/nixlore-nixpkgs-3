From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage is broken
Date: Sat, 25 Mar 2017 00:01:03 +0000
Message-ID: <23282.c289170744@nixpkgs.nixlore.dev>
In-Reply-To: <23282@nixpkgs.nixlore.dev>
References: <23282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23282#issuecomment-289170744
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Here](https://bitbucket.org/dermetfan/nixpkgs-extras/src)'s what I built on top of @P-E-Meunier's script:
```nix
# buildRustPackage.nix

{ pkgs ? import <nixpkgs> {}
, stdenv ? pkgs.stdenv
, rustPlatform ? pkgs.rustPlatform
, rustRegistry ? rustPlatform.rustRegistry }:

{ name
, release ? true
, doHydra ? false
, src
, buildInputs ? []
, ... } @ args:

stdenv.mkDerivation ({
    SSL_CERT_FILE = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
    RUST_BACKTRACE = 1;
    RUST_LOG = "${name}=info";

    configurePhase = ''
      # We don't need the configure phase
      # but leave the user the option
      # to specify his own.
    '';
  } // args // {
  inherit src;

  buildInputs = buildInputs ++ [
    rustPlatform.rust.rustc
    rustPlatform.rust.cargo
  ];

  postUnpack = ''
    export CARGO_HOME=$sourceRoot/.cargo
  '' + (if rustRegistry != null then ''
    mkdir -p $CARGO_HOME
    cat <<EOF > $CARGO_HOME/config
    [source.crates-io]
    replace-with = "nix-registry"

    [source.nix-registry]
    registry = "file://${rustRegistry}"
    EOF

    workdir="`pwd`"
    cd $sourceRoot
    cargo fetch --locked
    cargo clean
    cd "$workdir"

    rm -rf $CARGO_HOME/registry/index/*/.git
    find . -execdir touch --date=@$SOURCE_DATE_EPOCH {} \;
  '' else "");

  buildPhase = ''
    cargo build ${if release then "--release" else ""} --${if rustRegistry != null then "frozen" else "locked"}
  '';

  checkPhase = ''
    cargo test
  '';

  installPhase = ''
    install -m 755 -d $out/bin
    for bin in `find target/${if release then "release" else "debug"} -maxdepth 1 -type f -not -name .\*`; do
      install -m 755 $bin $out/bin/
    done
  '';

  distPhase = ''
    mkdir $out/tarballs
    tar cf $out/tarballs/${name}.tar `find . -maxdepth 1 -not -name . -not -name target -not -name .hg\* -not -name .cargo`
  '';

  hydraPhase = ''
    mkdir $out/nix-support
    for bin in `find $out/bin -type f`; do
      echo "file binary-dist $bin" >> $out/nix-support/hydra-build-products
    done
  '';

  postPhases = if doHydra then "hydraPhase" else "";
})
```
You can pass in your own registry so you don't have to update the rev in your local nixpkgs clone (or explicitely pass `null` to use the latest _crates.io_, which is **not deterministic**).

Usage example:
```nix
# default.nix

{ pkgs ? import <nixpkgs> {}
, buildRustPackage ? import ./buildRustPackage.nix { # or fetch from a repo
    inherit pkgs;
    rustRegistry = null;
  } }:

buildRustPackage {
  name = "cursedlife";

  src = ./.;

  buildInputs = with pkgs; [
    ncurses
  ];

  doCheck = true;
}
```
It should also be possible to adapt [`rust-packages.nix`] so that you could pass in the desired repo url and rev. That way we could choose any registry in each project's `default.nix` through something like
```nix
# ...
buildRustPackage = import ./buildRustPackage.nix {
  rustRegistry = pkgs.rustRegistry {
    src = pkgs.fetchFromGitHub {
      owner = "me";
      repo = "my-rust-registry";
      rev = "...";
    };
  };
}
# call buildRustPackage ...
```
This doesn't have a `depsSha256` yet but that could probably be added. Are there other advantages to writing a bundix-like tool instead?

[`rust-packages.nix`]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/rust-packages.nix
