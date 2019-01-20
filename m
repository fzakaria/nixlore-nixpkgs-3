From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [Help needed] Openmodelica 1.13.0 [WIP]
Date: Sun, 20 Jan 2019 19:29:20 +0000
Message-ID: <54383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54383
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix and upgrade OpenModelica.

This is still work in progress and help would be appreciated. At the moment, it fails at the quite end of the build process:
```
$ nix-build '<nixpkgs>' -A openmodelica
....
checking for references to /build/ in /nix/store/hgq4bh15p0imw5p2033yv4mw0s8qa60j-openmodelica...
RPATH of binary /nix/store/hgq4bh15p0imw5p2033yv4mw0s8qa60j-openmodelica/lib/x86_64-linux-gnu/omc/libModelicaStandardTables.so.0.0.0 contains a forbidden reference to /build/
builder for '/nix/store/1cp20ly7fqr1mjnsp7bp2cv0kpphx541-openmodelica.drv' failed with exit code 1
error: build of '/nix/store/1cp20ly7fqr1mjnsp7bp2cv0kpphx541-openmodelica.drv' failed
```
Any ideas how to fix this? I thought nix removes and fixes all this references automatically..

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
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54383
base-commit: ea0ab2fd05546a2cfe5eff07f92a819ec0151c55
