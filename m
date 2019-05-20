From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No -lgfortran when gcc and gfortran are installed
Date: Mon, 20 May 2019 07:02:07 +0000
Message-ID: <61736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61736
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to build https://github.com/markstock/vic2d on a newly installed NixOS system. I tried using ad-hoc package management to get my dependencies in order, but realized I was recreating `stdenv`, so I added a `default.nix` and tried using `nix-shell`. `default.nix` contains:
```
with import <nixpkgs> {};

stdenv.mkDerivation {
  name = "vic2d";
  buildInputs = [ pkgs.libpng pkgs.gcc pkgs.gfortran ];
}
```
For some reason, the resulting `gcc` cannot find `-lgfortran` to link, as shown in the output below.

Based on reading #31874 I thought it might have to do with the gfortran wrapper, so I tried adding a `gccAndGfortran` package as an input (see [here](https://gist.github.com/joseph-long/db5d88d1c0192c7d3c6315474f2e84a6/5c7eeae91b56d67386dfd05f840407f84be487c3)) but no luck.

### Steps to reproduce
```
git clone https://github.com/markstock/vic2d.git
cd vic2d
curl -OL https://gist.githubusercontent.com/joseph-long/db5d88d1c0192c7d3c6315474f2e84a6/raw/b90b7a0db7929535298a18cfa482816ea3ce278d/default.nix
nix-shell
make
```
Relevant output:
```
gcc -o vic2d  -O2 -funroll-loops -ffast-math -fomit-frame-pointer -fopenmp -std=c99 -march=native inout.o vic2d.o libvicmoc2d.a   -lgfortran -lpng -lm -lz
/nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/ld: cannot find -lgfortran
collect2: error: ld returned 1 exit status
make: *** [Makefile:79: vic2d] Error 1
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.37, NixOS, 19.03.172396.d740b2ee855 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61736
