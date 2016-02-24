From: "fxfactorial" <fxfactorial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Creating, Wrapping postgres extensions and playing nicely
Date: Wed, 24 Feb 2016 01:24:36 +0000
Message-ID: <13410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13410
X-GitHub-Login: fxfactorial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to wrap this postgres extension for nixpkgs https://github.com/eulerto/pg_similarity

my nix expression is: 

``` nix
{ stdenv, fetchFromGitHub, gcc, postgresql } :

stdenv.mkDerivation rec {
  name = "pg_similarity";
  src = fetchFromGitHub {
    owner = "eulerto";
    repo = "pg_similarity";
    rev = "adacf8ab8f6ed8304ff4c5dcffbf0378656091e1";
    sha256 = "1a40n405d37ichwmnz57wasb03jp7jiygac98zxdqr1zlkmjy4rd";
  };
  builder = ./builder.sh;
  buildInputs = [ postgresql gcc ];
  meta = {
    description = "Some functions";
    platforms = stdenv.lib.platforms.linux;
    license = stdenv.lib.licenses.gpl2;
  };
}
```

and my builder is: 

``` shell
# -*- shell-script -*-
source $stdenv/setup

chmod -R 755 $src

chmod -R 755 $(pg_config --libdir)
chmod -R 755 $(pg_config --sharedir)

cd $src

USE_PGXS=1 make
USE_PGXS=1 make install

mkdir -p $out
```

And this is crapping out at runtime when I try to use the extension with 
`create extension pg_similarity` in psql. 

I found some old threads with mentioning this but no real resolution and I see postgis in nixpkgs but it looks like its specialized for postgis, not a generic solution. 

What is the right way to install postgres extensions via nix? 

EDIT: Apparently there is a `postgresqlWithPlugins` but doesn't make much sense to me and the only example usages are like `postgis` which has a rather complicated build process.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13410
