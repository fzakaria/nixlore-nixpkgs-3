From: "aswan89" <aswan89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R package 'openssl' does not install
Date: Thu, 19 Oct 2017 22:04:11 +0000
Message-ID: <30593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30593
X-GitHub-Login: aswan89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installing the R package 'openssl' at a project level or user level as outlined in the [R-modules README](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/r-modules) throws the following error:

    Error: package or namespace load failed for 'openssl' in dyn.load(file, DLLpath = DLLpath, ...):
    unable to load shared object '/nix/store/izh9khd6nn25mdzcp2wnwmhgl5m0y6nw-r-openssl-.9.7/library/openssl/libs/openssl.so':
    libssl.so.1.0.0: cannot open shared object file: No such file or directory

### Steps to reproduce

Create a new directory, then create a `default.nix` file within it containing the following
```
let
  pkgs = import <nixpkgs> {};
  stdenv = pkgs.stdenv;
in with pkgs; {
  myProject = stdenv.mkDerivation {
    name = "myProject";
    version = "1";
    src = if pkgs.lib.inNixShell then null else nix;
    
    buildInputs = with rPackages; [
      R
      openssl
    ];
  };
}
```
Run `nix-shell .` within the new directory.

## Technical details

* System: NixOS 18.03pre118082.00e56fbbee (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 18.03pre118082.00e56fbbee
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30593
