From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] treewide: Remove crossConfig and add strictDeps
Date: Tue, 15 May 2018 00:21:54 +0000
Message-ID: <40529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40529
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix #40531

One exception to the `crossConfig` usage being old I did in https://github.com/NixOS/nixpkgs/commit/469fd8983276d851c19827cd9e78a89dd53a5914, using it control how flexible/rigid our handling of dependencies is. Instead of punning on `crossConfig`, we add a `strictDeps` which is by default just true for `hostPlatform != buildPlatform`. This means in packages that always need strict deps, we can do `strictDeps = true` instead of the far more confusing `crossConfig = true`.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

CC @srhb @TravisWhitaker

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40529
base-commit: 0fc21a364bfd6b2dea9010fdf21415ff3de1805a
