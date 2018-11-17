From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] chromiumOzone: init new chromium derivative package for Wayland
Date: Sat, 17 Nov 2018 02:01:54 +0000
Message-ID: <50486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50486
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

1. `firefox-nightly-bin` packages from `nixpkgs-mozilla` now have Wayland support enabled by default.

2. Chromium has some Wayland support via Ozone, but it's not the default build config.

3. The Chromium build infra is not simple, and I also don't have time to create a `chromium-git` to place in an overlay, which might be preferable to adding more variants of Chromium to nixpkgs.

4. This is working, in that as much work as is expected for an Ozone/Wayland build.

6. I'm pushing builds of `chromiumOzone` to `nixpkgs-wayland`'s cachix repo. More info: https://github.com/colemickens/nixpkgs-wayland. (Though I'm building this against `nixos-unstable`, whereas this PR targets `master`.)

Signed-off-by: Cole Mickens <cole.mickens@gmail.com>

#### LINKS ABOUT CHROMIUM/OZONE

* comment indicating that Ozone Wayland builds should be somewhat functional: https://bugs.chromium.org/p/chromium/issues/detail?id=578890&desc=2#c102
* docs on building for Linux desktop w/ Ozone-Wayland: https://chromium.googlesource.com/chromium/src/+/HEAD/docs/ozone_overview.md#linux-desktop-waterfall
* open issue indicating that upstream Chromium might need to be patched for Ozone on Linux scenarios: https://github.com/OSSystems/meta-browser/issues/187

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50486
base-commit: b1f767ef90233fb2157113655a1180e090efdb65
