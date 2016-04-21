From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Rust Updates
Date: Thu, 21 Apr 2016 14:44:29 +0000
Message-ID: <14870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14870
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Various Rust and Cargo updates.

rustc updated to 1.8.0
cargo updated to 0.9.0 (we can't update to 0.10.0, as it breaks our buildRustPackage function https://github.com/NixOS/nixpkgs/issues/11144#issuecomment-212079455) and enabled Darwin compatibility.
rustfmt updated to 0.4.0
heatseeker updated to 1.4.0
exa updated to 2016-04-20 to fix compilation with rustc 1.8.0
pijul now using stable rustPlatform
Added myself as maintainer for rustc and cargo.

Should fix: https://github.com/NixOS/nixpkgs/issues/10864

@vcunat I enabled parallel building for rustc, which you disabled here: https://github.com/NixOS/nixpkgs/commit/d7e87db0c7f8d0ed759261cdfbdd2c71a7933bf0. If those errors return - we could disable it again, but it builds okay on my NixOS and Darwin machines.

Rust head fails test suite on Mac OS X due net errors. I will investigate this later as rust stable compiles and runs okay.
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [x] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14870
base-commit: 46ae49fbff86803f855e2c880a900caf9c5a9d44
