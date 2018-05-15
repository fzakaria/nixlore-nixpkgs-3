From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: Remove uses of crossConfig and add strictDeps
Date: Tue, 15 May 2018 03:09:55 +0000
Message-ID: <40539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40539
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #40529

I carefully kept the *definition* of `crossConfig` in the stdenv adapter, as removing it would be a breaking change.

###### Motivation for this change

Besides the general idea of back-porting simple cross fixes, `strictDeps` is needed to make some large Haskell apps build. Yes, this can already be accomplished with `crossConfig = true`, but that is awful to teach and not really a public interface.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/40539
base-commit: 7394e5b15afd1eb78df62c63081da263a50b08fb
