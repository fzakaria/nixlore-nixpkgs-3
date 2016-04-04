From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rsyslog: 8.14.0 -> 8.17.0 (incl. dependencies)
Date: Mon, 04 Apr 2016 18:34:22 +0000
Message-ID: <14449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14449
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [X] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @wkennington 

In order to update `rsyslog` to 8.17.0, I needed to update `libksi`. The updates `libksi` is now in the `GuardTime` repository, so I had to switch over to that.
Additionally, `rsyslog` now required `libfastjson` from the `rsyslog` project.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14449
base-commit: c5741f5f52247e871e9615ecbd024dd3aafd2548
