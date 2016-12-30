From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] releaseTools.debBuild: split checkinstall into separate phase
Date: Fri, 30 Dec 2016 22:17:30 +0000
Message-ID: <21531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21531
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…ow to override them

###### Motivation for this change

This is needed for https://github.com/NixOS/nix/pull/1141 that improves situation with Nix Debian packages.

Continues https://github.com/NixOS/nixpkgs/pull/20767

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This breaks compatibility with current Nix's `release.nix` because `postInstall` now runs after `make install` and not after a resulting Debian package is installed (which seems more "right" to me). Because of this we need to merge those two PRs simultaneously.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21531
base-commit: c10288c171fcec37821c28b96437e933e41033d8
