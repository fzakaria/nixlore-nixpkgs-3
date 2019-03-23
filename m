From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: update debian patches url to snapshots.debian.org
Date: Sat, 23 Mar 2019 08:55:34 +0000
Message-ID: <58168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58168
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

in https://github.com/NixOS/nixpkgs/pull/56184#issuecomment-475829731 @qolii reported that the currently used debian patchset is gone from the mirrors. While the comment in the source suggested that we update them to a newer version in that case we should probably take a different approach in general. Having a systemd version in the tree that breaks after enough time has passed is probably a bad idea and we should use a stable source for the patches.

This change should be a no-op and safe to pick into our release branches that carry this version of systemd.

cc the usual systemd folks: @fpletz @vcunat @Mic92.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58168
base-commit: 2cc644411361fcdde9c9b3b84d1ddd8d87c435af
