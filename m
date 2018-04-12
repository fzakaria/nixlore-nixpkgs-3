From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cc-wrapper: More intelligent sierra hack
Date: Thu, 12 Apr 2018 23:53:48 +0000
Message-ID: <38881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38881
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I've done this twice before on stable branches https://github.com/NixOS/nixpkgs/pull/29096 https://github.com/NixOS/nixpkgs/pull/29935. This begs the question, why on earth did I not do it on master? The reason is `ld-wrapper.sh`'s `--rpath` injection hard-coded `.so`, which I sed-ed to `.dylib`, but wanted to make handle both as some broken build systems cause the use of `.so` on Darwin. Turns out, we never inject `--rpath` on Darwin, and really shouldn't on Linux either, so let's merge!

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
GitHub: https://github.com/NixOS/nixpkgs/pull/38881
base-commit: 80b6513fbf5789ff0208c19a89bae49df2b503ad
