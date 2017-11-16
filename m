From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv setup: Run setup hooks and other processing after accumulating deps
Date: Thu, 16 Nov 2017 00:49:49 +0000
Message-ID: <31723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31723
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Dependencies are now just accumulated in `findInputs`, and and their setup hooks and other side-effectual stuff run after. Some packages, along with work by @sjmackenzie IIRC, used `findInputs` separately. I'm a bit dubious of this in general, but this makes it better by having `findInputs` just, you know, find the inputs. In any event, I find the separation of concerns more readable, especially once I complicate the propagation logic in my yet-to-be-merged cross work.

This is a part of https://github.com/NixOS/nixpkgs/pull/31414 that currently actually works, heh.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31723
base-commit: 7c2834d4286fd6fd4c064b8dbfa5f64d2a6a3ca0
