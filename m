From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] R: Remove jdk dependency on aarch32/64
Date: Sat, 10 Nov 2018 14:37:38 +0000
Message-ID: <50179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50179
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove jdk from R dependencies on arm platforms, as there is no free jdk on arm.

###### Motivation for this change
Despite being free itself, R is unavailable on aarch64 (wtihout setting allowUnfree to true) because it has an optional dependency on jdk and there is no free jdk package on arm platforms.

###### Things done
Made jdk optional, exclude it from the build inputs on aarch32 and aarch64.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc: @peti

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50179
base-commit: b90bc0b2e3343e5c609163e3ae8c185dfc8ff1c7
