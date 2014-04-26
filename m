From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: $PYTHONPATH is not set when using nix-shell and pythonFull
Date: Sat, 26 Apr 2014 08:40:38 +0000
Message-ID: <2411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2411
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reproduce, create `default.nix` with following contents:
```
let
  pkgs = import <nixpkgs> {};
  stdenv = pkgs.stdenv;
in
  stdenv.mkDerivation rec {
    name = "test-env";
    src = ./.;
    buildInputs = [ pkgs.python27Full pkgs.python27Packages.numpy ];
  }
```
```
$ nix-shell
$ echo $PYTHONPATH
```
Returns an empty string.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2411
