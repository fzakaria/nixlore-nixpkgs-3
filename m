From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] weechat: Fix build on Darwin (TCL fix also)
Date: Mon, 16 Dec 2019 16:47:23 +0000
Message-ID: <75770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75770
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin weechat needs `gettext`.

Also, the TCL derivation assumes dlls end with `.so` even on Darwin, which causes it to create a dangling symlink.  The weechat changelog indicates that the mechanism for detecting the library location has changed in this version, and the new version tries to link against the dangling symlink, causing it to fail.

The TCL bit causes a lot of rebuilds, so this PR is to `staging`.

###### Motivation for this change

Update of weechat derivation broke building on Darwin.

###### Things done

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

weechat cc @lovek323 @the-kenny @lheckemann @ma27
tcl cc @vrthra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75770
base-commit: 3e046ee556190a833cb9583166b25193e8ee1f0c
