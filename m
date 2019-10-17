From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python: package set updates primarily for Python 3.8 support
Date: Thu, 17 Oct 2019 10:16:44 +0000
Message-ID: <71222.c543107635@nixpkgs.nixlore.dev>
In-Reply-To: <71222@nixpkgs.nixlore.dev>
References: <71222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71222#issuecomment-543107635
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About zope. All packages use the same `__init__.py` and same `namespace_packages=['zope'],` in `setup.py`. Checked with

```nix
with import ../nixpkgs {};
with lib;

let
  isZope = k: v: hasPrefix "zope" k;
  pkgs = filterAttrs isZope python3.pkgs;
  srcs = catAttrs "src" (attrValues pkgs);

  builder = src: stdenv.mkDerivation {
    name = src.name;
    inherit src;
    dontBuild = true;
    nativeBuildInputs = [ unzip ];

    installPhase = ''
      mkdir -p $out
      cp src/zope/__init__.py  $out/__init__.py
      cat setup.py | grep namespace > $out/setup.py
    '';

  };

  copies = map builder srcs;

in runCommand "zope" {
} ''
  mkdir -p $out
  pushd $out
  for copy in ${concatStringsSep " " copies}; do
    ln -s $copy .
  done
''
```
