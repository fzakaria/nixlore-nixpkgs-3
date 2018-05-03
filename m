From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curtsies broken
Date: Thu, 03 May 2018 07:53:38 +0000
Message-ID: <39850.c386217075@nixpkgs.nixlore.dev>
In-Reply-To: <39850@nixpkgs.nixlore.dev>
References: <39850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39850#issuecomment-386217075
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Executing `./execute_this`  inside `lnl7/nix:2018-03-13-patch1` (https://github.com/LnL7/nix-docker) reproduces it for me in 100% of the cases.

Save as `execute_this`:
```
#!/usr/bin/env nix-shell
#!nix-shell ./foobar.nix --pure -i sh
echo this is never reached

```
```
# foobar.nix
let
  pkgs = import <nixpkgs> {};

  inherit (pkgs) stdenv;

in stdenv.mkDerivation {
  name = "Blah";
  version = "0.0.1";

  buildInputs = [
    pkgs.stdenv
    pkgs.git
    pkgs.jq

(with pkgs;python36.withPackages(ps: with ps; [ python36Packages.boto3 python36Packages.pyqt5 python36Packages.jinja2 python36Packages.docopt  python36Packages.bpython     python36Packages.bootstrapped-pip python36Packages.dill python36Packages.docker_compose python36Packages.jinja2]))
  ];

  NIX_PATH = "nixpkgs=${pkgs.path}";
}
```I made no modifications to `<nixpkgs>`.
