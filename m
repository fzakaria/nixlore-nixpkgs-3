From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] alembic: use threadsafe hdf5
Date: Sun, 22 Oct 2017 10:00:17 +0000
Message-ID: <30682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30682
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Allowing `alembic` (and perhaps other libraries) to load `hdf5` encoded files in a concurrent manner. To achieve this, this change:

- Enables thread-safe support in `hdf5` in a separate package `hdf5-threadsafe`.
- Use the later for the `alembic` package

###### Discussion

By default, `hdf5` is not thread-safe hence `--enable-threadsafe` is mandatory to load `alembic` file (using `hdf5`) in a concurrent context.

However this change is not benign for all `hdf5` users: the High Level (`hl`) library included in `hdf5` does not officially support thread safety. The recommended way is to `--disable-hl`. However this may not be acceptable for some users of hdf5 (actually 21 derivation in nixpkgs). So I do not propose this for the default hdf5 derivation.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30682
base-commit: f9a0769e024a10ab910767a8db31410794d4dba0
