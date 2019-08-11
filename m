From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/fuse: init
Date: Sun, 11 Aug 2019 14:21:29 +0000
Message-ID: <66480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66480
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a module for /etc/fuse.conf.
Fixes #30923.

This was requested multiple times now so it seems to be worth a module.

TODOs for review/discussion (optional, the current implementation already works and is ready to be merged):
- [ ] Is the path/namespace ok? `program.fuse` loooks better, than e.g. `fuse.*` but I would assume that most `program.*` modules usually have an enable option.
- [ ] Do we need an enable option? This could be useful to prevent `fuse` and `fuse3` from being installed, avoid the `suid` binaries, and blacklist the kernel module (but it should remain enabled by default).
- [ ] Should I move all fuse related logic into this module? I.e. from `nixos/modules/profiles/base.nix` and `nixos/modules/security/wrappers/default.nix`?

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66480
base-commit: 18fa1c335e9e643a1fad753a04a849415588ec2b
