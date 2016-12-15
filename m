From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs/stdenv/generic/setup.sh taints PATH with unexecutable binaries during cross build
Date: Thu, 15 Dec 2016 23:05:59 +0000
Message-ID: <21191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21191
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

pkgs/stdenv/generic/setup.sh needs to be smarter about which crossPkgs with a /bin directory it adds to the PATH, specifically `coreutils bash busybox` and probably some others.


### Steps to reproduce

  add `buildInputs = [ coreutils ];` and try to build the `.crossDrv`

  basic operations used in a `buildCommand` like `cp` `mkdir` etc will fail because `coreutils.crossDrv` has replaced the native binaries.

## Technical details
* System: "16.03pre75806.77f8f35"
* Nix version: nix-env (Nix) 1.12pre1234_abcdef
* Nixpkgs version: 17.03.git.01febe0 (Gorilla)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21191
