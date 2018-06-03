From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-wrapper, bintools-wrapper: unbreak include/link paths when cross-compiling
Date: Sun, 03 Jun 2018 20:40:02 +0000
Message-ID: <41429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41429
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

2110c0bd3009279ceec291f07bfbf063cb5ba6a0 refactored `cc-wrapper` and `bintools-wrapper` to use [pkgs/build-support/setup-hooks/role.bash](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/role.bash). There appears to have been a small mistake in how this was done, which caused dependencies to be added `NIX_TARGET_CFLAGS/LDFLAGS` instead of `NIX_CFLAGS/LDFLAGS` when cross-compiling.

I discovered this when attempting to cross compile `tmon`, which failed because it was unable to find its `ncurses` dependency. With this PR, it successfully compiles.

###### Things done

Use `getHostRoleEnvHook` instead of `getTargetRoleEnvHook`, which looks at `$depHostOffset` instead of `$depTargetOffset`.

cc @Ericson2314

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41429
base-commit: d1ebf508f508603fdc592f3ac12b1ad6b8d91849
