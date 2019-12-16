From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] weechat: Fix build on Darwin
Date: Mon, 16 Dec 2019 19:00:56 +0000
Message-ID: <75785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75785
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The weechat version update from 8 days ago broke building on Darwin for two reasons.

First, `gettext` is necessary to build on Darwin.

Second, the `tcl` derivation assumes dll names end in `.so` on every platform, causing it to make a dangling symlink on Darwin.  The weechat changelog indicates that they change how they detect the TCL library -- as a result, weechat attempted to link against the dangling symlink and failed.

###### Things done

I was careful to ensure the TCL derivation evaluate the same on Linux.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

weechat: cc @lovek323 @the-kenny @lheckemann @ma27
tcl: @vrthra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75785
base-commit: 54d52ec0bfebe39e8032bb95484a9af311a6c66a
