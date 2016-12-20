From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python/pillow: Disable tests on Darwin
Date: Tue, 20 Dec 2016 00:21:08 +0000
Message-ID: <21293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21293
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
On Darwin, Pillow breaks when testing `ImageGrab` due to its inability to add `screencapture`. This prevents NixOps from being built on NixOS. Disable tests from running on Mac until `screencapture` can be included in the build inputs (currently, `screencapture` is not included directly into nixpkgs).

Removing the `ImageGrab` test does not alleviate all problems, as other problems arise; therefore, this seems to be the best path until the situation is alleviated. 

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21293
base-commit: 3e92b56be35605923b1f29f3f335aac1e2764065
