From: "vklquevs" <vklquevs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] guile_ncurses: Fix failure to load module
Date: Wed, 12 Oct 2016 19:54:35 +0000
Message-ID: <19494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19494
X-GitHub-Login: vklquevs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `guile_ncurses` package does not work, as it cannot find its own shared library. This patch updates every reference to the shared library name (`libguile-ncurses`) to use its absolute path.

(RE #19493: the only other module with this problem is `guile-opengl`).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/19494
base-commit: 1371499530aa99f2568c4dd350eb815fa653501a
