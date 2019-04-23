From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add mutter nvidiga eglstream support
Date: Tue, 23 Apr 2019 17:44:38 +0000
Message-ID: <60100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60100
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Make it possible to run a gnome shell wayland session using nvidia drivers.

This is supported on both [fedora](https://src.fedoraproject.org/rpms/mutter/blob/master/f/mutter.spec#_125) and [arch](https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/mutter#n44).

###### Things done

Checked that `mutter` runs (`mutter --wayland --nested`), but I don't have any nvidia hardware so can't be sure that the intended functionality actually works.

I opted to package https://github.com/NVIDIA/eglexternalplatform inline.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60100
base-commit: 78e0c60f99440b7200359000bea50d00f4f5c0f5
