From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Rust] How to package crate without Cargo.lock
Date: Wed, 11 Oct 2017 14:25:50 +0000
Message-ID: <29981.c335828349@nixpkgs.nixlore.dev>
In-Reply-To: <29981@nixpkgs.nixlore.dev>
References: <29981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29981#issuecomment-335828349
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How would I do that?

---

This is what I have so far:

```nix
{
  mkImagPackage = { pkgs, pname, version, cratePath, sha256, cargoLock }:
    pkgs.rustPlatform.buildRustPackage rec {
      inherit pname version;

      name = "${pname}-v${version}";
      sourceRoot = "imag-src/${cratePath}";

      src = pkgs.stdenv.mkDerivation {
        name = "${pname}-src";
        src = pkgs.fetchFromGitHub {
          inherit sha256;
          owner  = "matthiasbeyer";
          repo   = "imag";
          rev    = "v${version}";
        };

        phases = [ "unpackPhase" "buildPhase" ];

        buildPhase = ''
          cat ${cargoLock} > Cargo.lock
          mkdir $out -p
          cp ./* -rv $out
        '';
      };

      depsSha256 = "2pbb0swgpsbd6x3avxz6fv3q31dg801li47jibz721a4n9c0rssx";

      buildInputs = with pkgs;
        [ cmake curl gcc libpsl openssl pkgconfig which zlib ];

      meta = with pkgs.stdenv.lib; {
        description = "imag";
        homepage = https://imag-pim.org;
        license = with licenses; [ lgpl2 ];
        maintainers = with maintainers; [ matthiasbeyer ];
        platforms = platforms.linux;
      };
    };

  imag = { pkgs }: mkImagPackage {
    inherit pkgs;
    pname     = "imag";
    version   = "0.4.0";
    sha256    = "0vsfhark6l8g7vp4bd1dm24icy7a9kv40x8g7smh4lwf6m860m23";
    cratePath = "bin/core/imag";
    cargoLock = ./imag-cargolock-0.4.0;
  };
}
```

and it fails with

```
unpacking source archive /nix/store/40jwm1z31ly50ni9mhkns1jk44apypl3-imag-src
source root is imag-src/bin/core/imag
installing
Fetching /tmp/nix-build-imag-v0.4.0-fetch.drv-0/imag-src/bin/core/imag to /nix/store/209rpb8lky6n0gk2d8xw9bqz5za82zl9-imag-v0.4.0-fetch
Setting up git templatedir
Using rust registry from /nix/store/5blib6rllbs6c9jyqac9pbnmx3j9xaw8-rustRegistry-2017-10-03

ERROR: The Cargo.lock file doesn't exist

Cargo.lock is needed to make sure that depsSha256 doesn't change
when the registry is updated.

builder for ‘/nix/store/y12kvr1byii3slb5wzi07w4n7r2rkzp5-imag-v0.4.0-fetch.drv’ failed with exit code 1
killing process 5272
killing process 5273
error: build of ‘/nix/store/y12kvr1byii3slb5wzi07w4n7r2rkzp5-imag-v0.4.0-fetch.drv’ failed
```

... the line that irritates me is `Fetching /tmp/nix-build-imag-v0.4.0-fetch.drv-0/imag-src/bin/core/imag to /nix/store/209rpb8lky6n0gk2d8xw9bqz5za82zl9-imag-v0.4.0-fetch` here.
