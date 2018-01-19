From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fixed GHCJS
Date: Fri, 19 Jan 2018 08:01:57 +0000
Message-ID: <34037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34037
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- The bindists are [not currently suitable](https://github.com/NixOS/nixpkgs/issues/33815) for bootstrapping GHCJS
- GHCJS needs to be built with the GHC version it represents
- The `haddock` library in the package set depends on GHC 8.2's `Cabal` version, so needs to be downgraded.
- `ghcjsHEAD` has a library dependency on `Cabal` (< 2.0), but needs `cabal-install` (>= 2.0) as a build tool. I think the best way to satisfy this is to just pass `pkgs.cabal-install` as the tool.

We *should* fix the bindists issue, but that's orthogonal to this PR.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34037
base-commit: 8297025d28fdad7b8dc5840f6d7673154c16b630
