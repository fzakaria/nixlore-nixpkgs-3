From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libclang doesn't respect NIX_CFLAGS_COMPILE
Date: Wed, 11 Jul 2018 15:53:26 +0000
Message-ID: <43366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43366
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

libclang is a compiler in its own right. Unlike clang or GCC, it is not wrapped to respect our NIX_CFLAGS_COMPILE variable. This means that dependencies are not pulled in correctly leading to unexpected behavior. A few places where this is worked around currently:

- https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox/common.nix#L117
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/misc/cquery/default.nix#L34
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/jucipp/default.nix#L51

### Possible solution

Create a "libclang-wrapper" or patch that forces the ```NIX_CFLAGS_COMPILE``` & ```${stdenv.cc}/nix-support/*-cflags``` flags to be added automatically.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43366
