From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openblas: Fix build issue when inside VM and CPU is undetected
Date: Fri, 09 Dec 2016 09:46:18 +0000
Message-ID: <21016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21016
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Trying to build openblas inside a virtual machine leads an undetected CPU and a build failure.
I circumvent this the same way it is done in the OpenBLAS .travis.yml: https://github.com/xianyi/OpenBLAS/blob/master/.travis.yml and set the TARGET flag to NEHALEM. It is odd that we have to do this even though DYNAMIC_ARCH is set. That is why I opened an issue upstream:
https://github.com/xianyi/OpenBLAS/issues/1027

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21016
base-commit: ff8ec02497412484a54b57ada43e843aec570ba5
