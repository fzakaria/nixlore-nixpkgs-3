From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Try to package gaminganywhere
Date: Sun, 24 Feb 2019 02:06:16 +0000
Message-ID: <56273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56273
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried first to adapt the hello.nix from the nixos documentation but then it wanted libX11 and if I add libX11 to the inherit line it does not work.

The buildscript:
```
export PATH="$gnutar/bin:$gcc/bin:$gnumake/bin:$coreutils/bin:$gawk/bin:$gzip/bin:$gnugrep/bin:$gnused/bin:$binutils/bin"
tar -xzf $src
cd gaminganywhere-0.8.0/ga
# ./configure --prefix=$out
make
make install
```
the current version of my nix file looks like that:
```
{ stdenv, fetchurl, libX11}:
stdenv.mkDerivation {
  name = "ge-0.8.0";
  builder = ./ga-builder.sh;
  inherit  libX11;
  # buildInputs = [gnutar gzip gnumake gcc coreutils gawk gnused gnugrep libX11];
  src = fetchurl { ￼
    url = https://github.com/chunying/gaminganywhere/archive/v0.8.0.tar.gz;
    sha256 = "1md7jsfd8pa45z73bz1kszpp01yw6x5ljkjk2hx7wl800any6465";
  };
}
```
when I try to build with nix-build -A I get following error:
error: cannot auto-call a function that has an argument without a default value ('stdenv')

Can somebody explain to me what that means?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56273
