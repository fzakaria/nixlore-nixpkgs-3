From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] gmic & gmic-qt: update & clean-up
Date: Sat, 07 Sep 2019 12:08:15 +0000
Message-ID: <68257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68257
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Previously, we had `gmic` package that contained a `gimpPlugin` output with GTK plug-in for GIMP. That plug-in was dropped upstream, in favour of multiple Qt plug-ins inside of `gmic-qt`. We already had an older version of `gmic-qt` packaged for Krita, so I generalized it. I updated both packages and cleaned them up significantly.

Initially, I wanted to link gmic-qt against the packaged gmic library but the convoluted build system just does not like it. gmic headers point to `./CImg.h`, which is not there, gmic-qt expects cpp files from gmic in `../src`…

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
   - [x] `gmic-qt` (standalone) runs and at least some filters work
   - [x] `gmic-qt-gimp` is loaded and at least some filters work
   - [ ] `gmic-qt-krita` is loaded and at least some filters work
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @AndersonTorres (cimg), @rycee (gmic), @nek0 (gmic-qt)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68257
base-commit: 1878a249e9f2d2de6b7bbf9e430941dc278957be
