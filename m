From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qtcreator: enable on aarch64 and armv7
Date: Sat, 18 Aug 2018 19:56:23 +0000
Message-ID: <45312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45312
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch (from https://bugreports.qt.io/browse/QTCREATORBUG-8107) to allow botan to build on arm.

###### Motivation for this change
QtCreator can be built and run on aarch64 and aarch32, but one of its components, botan, requires patching. Patch taken from https://codereview.qt-project.org/#/c/79728/.

###### Things done
Added patch to fix qtcreator build on aarch64 and aarch32. Added these architectures to the supported platforms.

N.B. Believe it should work on aarch32, but have only tested on aarch64

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @akaWolf

---
I haven't yet looked into whether qtcreator's copy of botan differs significantly from the botan in pkgs/development/libraries/botan. It might make sense to patch that and make qtcreator use system botan instead of its bundled botan.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45312
base-commit: 955f391e29ada1d3a0ca4b345dae7ddef64167ec
