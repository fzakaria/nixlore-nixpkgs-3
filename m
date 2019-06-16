From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Drop obsolete wayland compositors
Date: Sun, 16 Jun 2019 10:18:36 +0000
Message-ID: <63195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63195
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- [x] pkgs/applications/window-managers/orbment/bemenu.nix
- This is now replaced by https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/bemenu/default.nix
- [x] pkgs/applications/window-managers/orbment/default.nix
- Not updated since 2016

- [x] pkgs/applications/window-managers/velox/default.nix
- Not used by anyone but its author, has no active development, all of its components are not compatible with other compositors
- [x] pkgs/applications/window-managers/velox/dmenu.nix
- [x] pkgs/applications/window-managers/velox/st.nix
- [x] pkgs/applications/window-managers/velox/swc.nix
- [x] pkgs/applications/window-managers/velox/wld.nix

- [x] pkgs/development/libraries/wlc/default.nix
- Move to `pkgs/applications/window-managers/way-cooler/wlc.nix` nothing but `way-cooler` currently uses it. Once there will be release of way-cooler using `wlroots`, we will drop wlc.nix

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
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
GitHub: https://github.com/NixOS/nixpkgs/pull/63195
base-commit: 1ab2e927a6398822e9888347237b2a178326258e
