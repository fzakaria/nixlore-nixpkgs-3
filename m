From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pgmanage 10.1.1
Date: Wed, 07 Mar 2018 21:47:00 +0000
Message-ID: <36452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36452
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/pgManage/pgManage/releases/tag/v10.1.1

###### Things done

Running the test suite:
```
nix-build nixos/release.nix -A tests.pgmanage.x86_64-linux
```
currently fails on some unrelated [assertion failure in <nixpkgs/pkgs/build-support/closure-info.nix>](https://github.com/NixOS/nixpkgs/blob/0d0021588015105696eb4981da7a835ec6b2e45b/pkgs/build-support/closure-info.nix#L11). When building with nix-2.0 using:
```
nix-shell -p nixStable2 --run 'nix-build nixos/release.nix -A tests.pgmanage.x86_64-linux'
```
I get a different error on the closure-info derivation:
```
building path(s) ‘/nix/store/sya4c8xzhsqbkj8by79b0f4w3sgxqvxi-closure-info’
/nix/store/aj9rz4k3xvg8q9fzqfnb0q123707zp0n-builder: line 1: .attrs.sh: No such file or directory
```
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36452
base-commit: 25473a61ae3a1b35c73ef60651df356c0196c27b
