From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] haskellPackages.tensorflow-mnist-input-data: fetch
Date: Wed, 05 Sep 2018 15:19:48 +0000
Message-ID: <46103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46103
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
Prefetch data so that the package doesn't try to connect to the internet.
See https://github.com/NixOS/nixpkgs/issues/46029

`nix-build -A haskellPackages.tensorflow-mnist ~/nixpkgs` still fails though because of
```
Setup: Encountered missing dependencies:
tensorflow-mnist-input-data -any
```
definition of the package tensorflow-mnist seems
```
       broken = true;
     }) {tensorflow-mnist-input-data = null;};
```
@peti git blame says that code is generated. Anyway to not set tensorflow-mnist-input-data to null ?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46103
base-commit: b285ea77c2a804333d4a5fec97017e9dccb4545d
