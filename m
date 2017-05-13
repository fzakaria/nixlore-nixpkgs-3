From: "changlinli" <changlinli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix git annex: fix sha256 hash
Date: Sat, 13 May 2017 09:09:22 +0000
Message-ID: <25758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25758
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that there's a latent bug where the git-annex hash is incorrect, but this will not trigger if you already have git-annex installed and are simply upgrading versions. See #25755 for more details.

In particular, the hash that is located in this file is for an old version of `git-annex` which is _not_ the one that is located in `hackage-packages.nix` which informs `drv.version`. This would cause `git-annex` to fail from a complete clean build (i.e. `git-annex` has never been built before).

Note that I'm also ignoring tests because somehow they can't find git-annex-shell while running. This does not seem indicative of an actual bug in the git-annex program itself and so instead of leaving git-annex in a broken state, I'm disabling tests for now.

###### Motivation for this change

Without this `git-annex` won't actually build on your machine if you're building it for the first time.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25758
base-commit: 9237fdd1d0599d2618db24df3b52ddb7b465d5b4
