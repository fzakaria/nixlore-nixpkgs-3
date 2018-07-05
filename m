From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/3]_network-manager:_1.10.6_=E2=86=92_1.12.0?=
Date: Thu, 05 Jul 2018 21:41:59 +0000
Message-ID: <43087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43087
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://blogs.gnome.org/lkundrak/2018/06/29/networkmanager-1-12/

There is now a meson support in network-manager but we cannot use it since it always tries to build docs ([attempt here](https://github.com/jtojnar/nixpkgs/tree/nm-meson)). It fails because docs generator uses GObject introspection but we are patching `g-ir-scanner` to produce absolute paths, which, of course, do not exist before installation.

Upstream now disables the legacy `nm-glib` by default, we are enabling it here since some packages probably still rely on it. Is there a way to find those packages?

cc @obadz Password entering in nm-applet should now work even without GNOME Keyring: https://gitlab.gnome.org/GNOME/network-manager-applet/issues/3

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43087
base-commit: 66cb10a2acc88d9a6385dc1302a5e965089b9999
