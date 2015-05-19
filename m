From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] added flags/switches necessary to get openblas to compile on osx
Date: Tue, 19 May 2015 20:21:18 +0000
Message-ID: <7899.c103658025@nixpkgs.nixlore.dev>
In-Reply-To: <7899@nixpkgs.nixlore.dev>
References: <7899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7899#issuecomment-103658025
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I have no idea what is causing the current `gfortran` expression in `nixpkgs` to fail. It has about 1000 layers of redirection and is super confusing. However, I was able to get the following expression to install just fine on OS X 10.9.5 (note of course this is for version `5.1.0`):
``` nix
with import <nixpkgs> {};

stdenv.mkDerivation rec {
  name = "gfortran";
  version = "5.1.0";
  buildInputs = [gmp mpfr libmpc];
  src = fetchurl {
    url = "https://ftp.gnu.org/gnu/gcc/gcc-${version}/gcc-${version}.tar.bz2";
    sha256 = "1bd5vj4px3s8nlakbgrh38ynxq4s654m6nxz7lrj03mvkkwgvnmp";
  };
  configureFlags = ''
    --enable-languages=fortran --enable-checking=release --disable-bootstrap
    --with-gmp=${gmp}
    --with-mpfr=${mpfr}
    --with-mpc=${libmpc}
  '';
  makeFlags = ["CC=/usr/bin/gcc"];
}
```
I'm not sure what the upside is of the current system is, but presumably there is some benefit... on the other hand, seeing as it's broken on OS X currently, and seeing as this worked just fine at least on my machine, perhaps we could put this in as a stop-gap? (Also, speaking personally, I much prefer the simplicity here over the serpentine way the `gcc` stuff gets defined currently)

By the way, the `CC=/usr/bin/gcc` flag is obviously not pure, but shouldn't ever be invalid on any OSX, so I'm not super worried about it. Also, looking at the output, I'm not entirely sure it actually had any effect since it kept using `clang` and `clang++` anyway...
