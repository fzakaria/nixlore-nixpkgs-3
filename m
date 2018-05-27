From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] os-prober: fix dependencies for version >= 1.75
Date: Sun, 27 May 2018 10:43:25 +0000
Message-ID: <41133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41133
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

os-prober's dependencies have changed since version 1.75. As a result, os-prober didn't work anymore on my system. The mechanism relying on lvm has been dropped in favor of grub-mount [1]. grub2 was not built with grub-mount enabled, so I added the relevant configure flags.

[1] https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=860833#23

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Tested via one or more NixOS test(s) : installer.nix fails for grub1 only (I didn't touch grub1 ?!?)
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` nox-review want to rebuild os-query (why?) and fails, but this is unrelated I think
- [x] Tested execution of all binary files (usually in `./result/bin/`) (of os-prober, not grub)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41133
base-commit: 55f2889baeb98a650d19948e2db9c01ae7f94edf
