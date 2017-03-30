From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wrk: use packaged openssl, luajit
Date: Thu, 30 Mar 2017 19:56:26 +0000
Message-ID: <24481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24481
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has the side effect of now building on darwin. Previously, the
vendored luajit would fail to build.

###### Motivation for this change

Want to build on darwin. Also using the nixpkgs luajit and openssl rather than the vendored copies included in wrk (the vendored luajit failed to compile on darwin).

Note I included `luajit` in the function arguments, rather than `lua` combined with a `lua = luajit` in the `callPackage` because this package will only work with `luajit` and not other implementations. Happy to change that if that's the wrong style.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24481
base-commit: 8f609149d12e6e4c0d4f01b59216ba52c81cb4e5
