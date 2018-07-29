From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Fix gobject-introspection, and package gnome-builder and dependencies
Date: Sun, 29 Jul 2018 05:49:40 +0000
Message-ID: <44187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44187
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I wanted to package GNOME Builder, but to do so I first had to package two other gnome.org libraries, and then I had to fix what appears to be a bug in the Nix packaging for gobject-introspection. That bug is described in the commit message in the first commit in this series, so here I'll focus on details about the series as a whole.

I've based this series against staging, because gobject-introspection has a lot of reverse dependencies.  Implicitly, I've tested 33 packages that depend on gobject-introspection that are in the transitive closure of GNOME Builder, and they work correctly with this commit. The existing packages apparently worked correctly without this fix as well, but GNOME Builder in particular installs its libide-1.0.so in an unusual path that `g-ir-scanner` couldn't previously parse from `ldd` output.

The three new packages don't need to be built against staging, but they aren't useful without the whole series, so I figure they should all get build-tested at once.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44187
base-commit: 3877501f9da61025f21abf22c40e6a6a81d04afd
