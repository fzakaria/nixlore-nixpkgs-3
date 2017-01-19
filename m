From: "jascase901" <jascase901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: impure path when trying to build opencv with cuda
Date: Thu, 19 Jan 2017 23:30:56 +0000
Message-ID: <21994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21994
X-GitHub-Login: jascase901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
running nix-shell . with default.nix that sets enableCuda to true causes opencv to fail building with

impure path `/lib64/libz.so' used in link
collect2: error: ld returned 1 exit status

### Steps to reproduce
nix-shell .

##### Default.nix:
```
let
  pkgs = import <nixpkgs> {};
  stdenv = pkgs.stdenv;
  cuda-opencv3 = pkgs.opencv3.override{
enableCuda = true;
};
in rec {
  examplecuda = stdenv.mkDerivation rec {
    name = "example-cuda";
    src = ./.;
    buildInputs = [pkgs.cmake cuda-opencv3 pkgs.cudatoolkit pkgs.linuxPackages.nvidia_x11 pkgs.makeWrapper ];

    preBuild = ''
      export CUDA_PATH="${pkgs.cudatoolkit}"
    '';

    installPhase = ''
      mkdir -p "$out/bin"
      cp -r ./bin/*/*/release/* "$out/bin"

      for file in `ls $out/bin`; do
      	  echo "$file";
	  wrapProgram "$out/bin/$file" \
	              --prefix LD_LIBRARY_PATH ":" "${pkgs.linuxPackages.nvidia_x11}/lib"
      done
    '';


  };
}
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
Centos 7
3.10.0-327.22.2.el7.x86_64

* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.4

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
17.03pre97542.c1ecf36

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21994
