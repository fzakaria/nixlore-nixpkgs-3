From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No in-build execution for CMake managed builds
Date: Mon, 23 Jan 2017 14:59:13 +0000
Message-ID: <22060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22060
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I try to migrate a library written in C++ build via CMake to Nix. The test executables also written in C++ are part of this project. CMake allows in-build execution (and therefor in-build testing), because it sets the RPATH for the build executable.

Nixpkgs skips adding this RPATH by setting [CMAKE_SKIP_BUILD_RPATH`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L52). This behavior breaks the possibility to test the library or call built executables during build.

### Workarounds
* Expand LD_LIBRARY_PATH; Following command gives an overview how many derivations tackle this issue.
`.../nixpkgs $ git grep -E "LD_LIBRARY_PATH.*pwd"`
* Install before checking/install project before checking/testing


## Proposal
The canonical behavior of CMake should be preserved and CMAKE_SKIP_BUILD_RPATH should not be set.

What do you think about this issue?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22060
