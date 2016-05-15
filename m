From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texlive package list: 2015-09-17 -> 2016-05-15
Date: Sun, 15 May 2016 22:39:38 +0000
Message-ID: <15488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15488
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Supersedes #15292. Followed approach in [default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/typesetting/tex/texlive-new/default.nix#L35). `nix-build -E 'with import <nixpkgs> {}; texlive.combine { inherit (texlive) scheme-full; }'` runs successfully. Adding updated packages to `fixedHashes.nix` missed out on new packages, but I don't know whether there's some other recommended way of adding new packages.

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15488
base-commit: d122c6134586a4188e3a812ef66835c17008a6ee
