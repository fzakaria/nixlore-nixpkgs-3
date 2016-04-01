From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ibus-engines.mozc: build protobuf dependency using clang.
Date: Fri, 01 Apr 2016 17:06:05 +0000
Message-ID: <14373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14373
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment, `ibus-engines.mozc` fails to build because it cannot link protobuf.  mozc is built with clang (upstream requirement), and libprotobuf is built using g++ (at least on Linux).  This PR overrides the protobuf dependency to always be built with clang.
###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

cc @ericsagnes 

Fixes #14261.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14373
base-commit: 17f41a799699480135bc19a4971aa0c957a85b33
