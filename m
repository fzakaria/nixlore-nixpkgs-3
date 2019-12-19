From: "gustavderdrache" <gustavderdrache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] oniguruma: set CMake flags for static builds
Date: Thu, 19 Dec 2019 15:20:00 +0000
Message-ID: <75950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75950
X-GitHub-Login: gustavderdrache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This change makes it possible to build oniguruma statically, based on what I found in the [CMakeLists.txt](https://github.com/kkos/oniguruma/blob/master/CMakeLists.txt#L9). Ultimately this unblocks my building PHP 7.4 statically (since multibyte support requires oniguruma now).

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75950
base-commit: fd9a8608ab8803ed43734bec30a7d602fd00d1df
