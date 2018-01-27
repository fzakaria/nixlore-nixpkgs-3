From: "dylex" <dylex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnutls: fix (failing) p11-kit test
Date: Sat, 27 Jan 2018 18:14:50 +0000
Message-ID: <34338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34338
X-GitHub-Login: dylex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The p11-kit-trust test looks in /usr/lib for pkcs11 modules.  As a result it is unnecessarily skipped on sandboxed builds, and fails on unsandboxed builds with a system p11-kit.  Replace hard-coded /usr/lib paths with pkg-config.

###### Motivation for this change

p11-kit-trust test was failing on my unsandboxed build because the system p11-kit-trust module was found instead, and skipped on normal builds because it wasn't looking in p11_kit.  pkg-config knows where it is and tests pass in both cases.

Happy to change if there's a better way to search for this library (e.g., `$buildInputs` or patch in hard-coded path) or it would be better to just force skip the test regardless.

This test does not exist (in this form anyway) in gnutls 3.5.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34338
base-commit: ac3b8fe91a1e3749fd7d7bf5dd6f3ce1eb055f95
