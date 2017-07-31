From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pkgs: refactor needless quoting of homepage meta attribute
Date: Mon, 31 Jul 2017 19:08:00 +0000
Message-ID: <27809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27809
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of packages are needlessly quoting the homepage meta attribute
(about 1400, 22%), this commit refactors all of those instances.

Command used for refactoring (using ripgrep): 
```
rg 'homepage = "[^\$\{#\(]*"' -g '!*-packages.nix' -g '!*-generated.nix' -l | xargs sed -i 's/homepage = "\([^\$\{#\(]*\)"/homepage = \1/g'
```

Notes: This excludes all the automatically generated files and the ones that contain an URL that wouldn't be valid unquoted (containing `${`/`#`/`(`), which obviously shouldn't be refactored.

###### Motivation for this change

Of the 6280 instances of the homepage attribute (`rg 'homepage = .*' -g '!*-packages.nix' -g '!*-generated.nix' -l | wc -l`), there are 1396 instances where it's needlessly quoted (`rg 'homepage = "[^\$\{#\(]*"' -g '!*-packages.nix' -g '!*-generated.nix' -l | wc -l`). This PR makes all of these uniform.

###### Things done

Tested the changes with
```
nix-env -f . -qaP --meta --json --drv-path --show-trace
```

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27809
base-commit: 2a8c1a942ec269e83adec427a5c8ff722e4968fa
