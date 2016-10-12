From: "vklquevs" <vklquevs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] guile: Populate LD_LIBRARY_PATH to load shared libraries
Date: Wed, 12 Oct 2016 18:10:21 +0000
Message-ID: <19493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19493
X-GitHub-Login: vklquevs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Guile modules rely on `LD_LIBRARY_PATH` to find any DLL components they use.
As it stands, `guile_ncurses` (and any other library bindings for Guile, such as `guileCairo` and `guileGnome`, though these are untested) will fail to load as they cannot find their own libraries.

This patch populates `LD_LIBRARY_PATH` with the `/lib` paths of loaded Nix packages, in the same way that it already populates `GUILE_LOAD_PATH`.

Motivating example:

```
$ nix-shell -p guile -p guile_ncurses --run "guile -c '(use-modules (ncurses curses))'"
[...]
ERROR: In procedure load-extension:
ERROR: In procedure dynamic-link: file: "libguile-ncurses", message: "file not found"
```
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19493
base-commit: 985dec611b53b57ff69ed14e8959d6b6c8e8ef1a
