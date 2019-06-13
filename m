From: "ktf" <ktf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Boost 1.70 cmake config broken
Date: Thu, 13 Jun 2019 22:45:30 +0000
Message-ID: <63104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63104
X-GitHub-Login: ktf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Looks like the CMake config files produced by boost 1.70 do not work correctly because they assume the headers and the library to be in the same top-level folder (they are not, due to the fact there is "out" and "dev").

### Steps to reproduce

Have a Cmakefile which does `find_package(Boost REQUIRED COMPONENTS unit_test_framework)` and try to build it.

## Technical details

```
→ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.5.0, macOS 10.14.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.1`
 - channels(ktf): `"nixpkgs-18.09pre154109.571b40d3f50, nixpkgs-19.03-19.03pre172363.b12b1e2f428, nixpkgs-unstable-19.09pre177248.ed1b59a98e7"`
 - nixpkgs: `/Users/ktf/src/nix/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63104
