From: "Balletie" <Balletie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pommed service: Replace broken pommed package with pommed-light
Date: Sun, 18 Dec 2016 20:00:02 +0000
Message-ID: <21267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21267
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The pommed package was marked as broken. It is also severely unmaintained. I therefore chose to replace it entirely with `pommed-light`, for now.

There are some forks of the original pommed to be found (in fact, `pommed-light` seems to be one) which aren't unmaintained. For example, Arch's AUR has a package [`pommed-jalaziz`](https://aur.archlinux.org/packages/pommed-jalaziz/) which seems to be maintained well.

So we could maybe follow the same example, and add two versions of pommed in our package tree: `pommed-jalaziz` and `pommed-light`. And then we could extend the service with an option (e.g. `services.hardware.pommed.package`) to allow the user to select a package.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21267
base-commit: 11fe837758d87cea8865159486cb0dcd34870436
