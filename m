From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildPythonPackage: Make setup hook part of nativeBuildInputs
Date: Thu, 21 Dec 2017 20:52:59 +0000
Message-ID: <32953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32953
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is better organization in general, but also needed to make python work with #26805.

(The long story is this: The `ensureNewerSourcesHook` needs to run *before* the `pkg/build-support/setup-hooks/set-source-date-epoch-to-latest.sh` setup hook, which is part of stdenv. Nothing currently enforces this very strongly, and with the changes I made in #26805 `buildinputs` have their inputs processed after `defaultNativeBuildInputs`.  `nativeBuildInputs` don't, however, so by properly organizing this, a good thing in any event, we side step the issue. Separately, I do plan on actually enforcing the dependency between the two setup hooks, rather than leaving it up to chance, however,)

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

CC @bgamari

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32953
base-commit: ab1362b7a55c49b24365b0aa1b6f0b45cfd02c63
