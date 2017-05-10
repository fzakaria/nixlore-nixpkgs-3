From: "drdaeman" <drdaeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Pycharm 2017 -> 2017.1.2
Date: Wed, 10 May 2017 12:53:51 +0000
Message-ID: <25673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25673
X-GitHub-Login: drdaeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

PyCharm was updated with a new release 2017.1.2. The commits here are pretty much minimal - just version and sha256 updates.

There's one thing, though - URL for pycharm-professional 2017.1 currently [responds with 403 error](https://download-cf.jetbrains.com/python/pycharm-professional-2017.1.tar.gz) for some reason (no issues for pycharm-community, that one works), which currently breaks `release-17.03` if someone has `idea.pycharm-professional` in their `configuration.nix`. So, I'd ask to please backport the changes to 17.03. This could be slightly inconvenient, as the directory was renamed since then (from `idea` to `jetbrains`), so unless that change is also merged there probably will be a merge conflict. To save time, you may want to check my branch [`pycharm-2017.1.2-release-17.03`](https://github.com/drdaeman/nixpkgs/tree/pycharm-2017.1.2-release-17.03), which does similar changes from current `release-17.03` branch. Please tell if you'd want me to make a PR for this.

Thanks!

###### Things done

- [ ] Tested using sandboxing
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
GitHub: https://github.com/NixOS/nixpkgs/pull/25673
base-commit: ac1599971f595e8c5bb3bb8f5ada4590eefeda9c
