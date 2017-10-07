From: "sid-kap" <sid-kap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to use gcc7?
Date: Sat, 07 Oct 2017 03:45:35 +0000
Message-ID: <30179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30179
X-GitHub-Login: sid-kap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried to include "pkgs.gcc7" as a build input in my project, but it could not be found.

### Steps to reproduce

My default.nix:
```
let
  pkgs = import <nixpkgs> {};
  stdenv = pkgs.stdenv;
in
stdenv.mkDerivation {
  name = "project";
  buildInputs = [ pkgs.gcc6 ];
  src = ./.;
}
```
## Technical details

* System: 17.03.1775.56da88a298 (Gorilla)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: "17.03.1775.56da88a298"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30179
