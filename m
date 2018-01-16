From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: arpack derivation partially broken
Date: Tue, 16 Jan 2018 03:43:45 +0000
Message-ID: <33921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33921
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Running the test suite (`doCheck=true`) in the arpack derivation (master, 34b4d41a844a769a1d34524d9df2241ffc725595), will produce two failed tests (see [log](https://gist.github.com/markuskowa/9c0fa5b53b555fc1cf4ae95e8a85984b))
The problem does not appear when I build the package against `blas` and `liblapack` instead of `openblas` ([arpack.nix](https://gist.github.com/markuskowa/19f3afe26da837ebc894c0cccf1642d1)). Upgrading `arpack` from version 3.3.0 to 3.5.0 gives the same results.

I recognized the problem when I tried to build an application (http://octopus-code.org/). Some tests involving `arpack` routines fail when build against the master `arpack`/`openblas` version.

### Steps to reproduce
enable doCheck=true` in pkgs/development/libraries/science/math/arpack/default.nix and build package.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.75, NixOS, 17.09.2683.360089b3521 (Hummingbird)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2683.360089b3521"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33921
