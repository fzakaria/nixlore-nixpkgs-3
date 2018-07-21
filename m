From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] add fetchclojar
Date: Sat, 21 Jul 2018 22:12:56 +0000
Message-ID: <43930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43930
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I'm working on a derivation that uses clojure and depends on clojar. I also want to create a tool clj2nix where I take all dependencies of a clojure project, calculate the sha sums and generate fetchclojar calls. Just for any work with clojure on nix, a clojar fetch helper function is needed.

This fetchclojar is based on fetchmaven under java-modules, because clojar is a maven2 repository, and many clojure dependencies use maven central dependencies. So for every depenency it makes sense to attempt both. This is the approach taken in the new dependency resolution tool for clojure called tools.deps https://github.com/clojure/tools.deps.alpha/blob/4f24e4ea6911e9a30a14979386f2b2cc3ad2ecc8/src/main/clojure/clojure/tools/deps/alpha/util/maven.clj#L56-L57

I hope this gets merged and I can continue my work on getting clojure based packages into nixpkgs.

###### Things done

- [ x ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ x ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ x ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43930
base-commit: bc4c0c4f4d5e6ec52a8001443c3fe6ce00220697
