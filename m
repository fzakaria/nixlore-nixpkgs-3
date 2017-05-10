From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] openmvs: init at current master
Date: Wed, 10 May 2017 12:33:12 +0000
Message-ID: <25672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25672
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Let's add OpenMVS to nixpkgs. This change enables OpenMVS to be built in a sane and quick manner.

On top of this, this change fixes a minor bug that arises when attempting to compile libraries using VCG. Header files assume implicit `std::` prefixing for the `isnan` and `isinf` functions supplied by `<cmath>`. This commit should alter that, in order to more specifically reference that.

The reason why the VCG library expression has been altered in this commit to, say, a separate PR stems from its importance in relation to the OpenMVS package. While this commit won't break other packages that rely on it, OpenMVS needs this commit to the VCG library in order to compile and function properly.
###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25672
base-commit: 77faaee1bee5745b2a835698819e6d2e9d84bf41
