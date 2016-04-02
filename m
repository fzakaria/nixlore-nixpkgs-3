From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] picosat: 960 -> 965, add proof support
Date: Sat, 02 Apr 2016 17:04:19 +0000
Message-ID: <14399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14399
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PicoSAT only supports proof output when compiled with the `--trace` flag.

There are quite a few packages that have optional proof/etc. output that is disabled at compile-time (for example CVC4 comes to mind).  If there are no objections, I'm going to go through the logic packages and enable at least some of the optional features.
###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

cc @roconnor @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14399
base-commit: cbca7d5707cc409c60cfc517feb679a80c82e5e2
