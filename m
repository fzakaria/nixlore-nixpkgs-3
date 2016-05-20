From: "Nekroze" <Nekroze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ldc: 0.17.1
Date: Fri, 20 May 2016 11:39:22 +0000
Message-ID: <15572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15572
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This adds a package for `ldc` the llvm based d compiler.

I have made a small change to the `dub` (the d build/dependency manager) package to allow it to detect whichever d compiler you give to the environment. In the past `dmd` was passed as via `propagatedBuildInputs` which means that when the `dub` and `ldc` packages are used together, `dub` uses `dmd` to compile when your package may have `buildInputs = [dub ldc];` which would be unexpected.

For some reason I could not get this to compile with anything older than `gcc6` and `clang` just would not compile it at any version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15572
base-commit: ca383765661bb5d977546f614d93af281f6a4393
