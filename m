From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] platforms/raspberrypi: enable kernelAutoModules
Date: Wed, 06 Jun 2018 16:13:34 +0000
Message-ID: <41594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41594
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`armv7l-hf-multiplatform` and `aarch64-multiplatform` platforms enable the `kernelAutoModules` option, which enables support for lots of miscellaneous hardware and features. This was missing from the `raspberrypi` platform.

###### Things done

This PR adds the options `kernelAutoModules=true` and `kernelPreferBuiltin=true` to the `raspberrypi` platform bringing it in line with the others. Both the mainline and rpi kernels build and run correctly with these options.

cc @dezgeg

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41594
base-commit: 19b4ec986a9efcbd0a3dca9141ef429d496e9f44
