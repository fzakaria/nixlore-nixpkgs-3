From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bazel: move darwin ad hoc code to darwin patch
Date: Thu, 23 Aug 2018 20:47:02 +0000
Message-ID: <45512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45512
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 8bf1a5c4692fcd0fc2487cad3144ca5482b2729b added theses lines to
fix the darwin build, but they were added to the patch for all systems
instead of the patch limited to darwin.

###### Motivation for this change

When trying to upgrade to bazel `0.16` using an override, I had to remove theses line to get a successful build on linux.

Using git blame, I discovered that they were added by commit 8bf1a5c4692fcd0fc2487cad3144ca5482b2729b as a fix for darwin. It works on linux without these lines, so I move them to the appropriate `darwinPatch` section.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45512
base-commit: 599963c81e3118c0c1eb02ffc3c1ff2155b5d80b
