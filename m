From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] gcc: Simplify configure flags
Date: Tue, 05 Dec 2017 22:44:50 +0000
Message-ID: <32361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32361
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

No more `crossAttrs.configureFlags`, simplified platform flags, and more tool env vars.

The history is intentionally complicated; it will assist me with bisecting various cross related regressions (especially the build != host == target GCC builds).

###### Things done

No native hashes should be changed. The first commits, "morally equivalent" to the final diff, are tested at https://hydra.nixos.org/jobset/nixpkgs/ericson2314-old-cross-known-good .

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

CC @bgamari

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32361
base-commit: 4b3df44fabeb60da777d27dba15e5c4f1154e65d
