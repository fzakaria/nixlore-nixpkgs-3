From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: collission between postgresql and python*Packages.psycopg2
Date: Tue, 31 Jan 2017 10:17:43 +0000
Message-ID: <22311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22311
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ nix-shell .
these derivations will be built:
  /nix/store/2qb8sbvplwcjn74byybfbwz58l19s1yj-python-and-tools.drv
building path(s) ‘/nix/store/94fb8lvn7s9lnf24hshb52sz3a0gr3j2-python-and-tools’
collision between `/nix/store/pnhpxiww5mwksxsa3sxfn64jkhfpszna-postgresql-9.5.5/bin/clusterdb' and `/nix/store/b2308rcn1xgjmnypqlm0ai162s6f7ayx-python-2.7.13-env/bin/clusterdb'
builder for ‘/nix/store/2qb8sbvplwcjn74byybfbwz58l19s1yj-python-and-tools.drv’ failed with exit code 25
error: build of ‘/nix/store/2qb8sbvplwcjn74byybfbwz58l19s1yj-python-and-tools.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
### Steps to reproduce
```

let
  pkgs = import <nixpkgs> {};
  python = pkgs.python27Full.withPackages (ps: with ps;
    [

      virtualenv

      sqlalchemy_1_0
      pyyaml
      pip
      wheel
      lxml
      pycurl
      numpy
      flask
      psycopg2
      pycparser
      cffi
      flake8
      functools32

      msgpack
      pyzmq

      tornado

      cryptography
    ]);

  env = pkgs.buildEnv {
    name = "python-and-tools";
    paths = [python] ++ (with pkgs;
      [
        libffi
        nss
        curl
        postgresql95
        libxml2
        libxslt
      ]);
  };

  script = ''
    echo redacted
  '';

  shell = pkgs.stdenv.mkDerivation {
    name = "workenv-qe";
 
    buildInputs = [env];
    shellHook = script;
   };

in shell

```
## Technical details
```
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03pre99626.f1ba2c8"
```
* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22311
