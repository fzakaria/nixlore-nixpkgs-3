From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] mesa: free up floating point textures (patents expired), 8.1.2 -> 8.1.4
Date: Wed, 11 Jul 2018 18:52:25 +0000
Message-ID: <43378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43378
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
1.a. https://cgit.freedesktop.org/mesa/mesa/commit/?id=66673bef941af344314fe9c91cad8cd330b245eb
1.b. https://www.phoronix.com/scan.php?page=news_item&px=OpenGL-Texture-Float-Freed
2. https://www.mesa3d.org/relnotes/18.1.3.html

###### Things done _(recently updated, 2018-07-25)_

- [x] As `mesa` now has floating point textures enabled by default - removed in `mesa` the trigger (`enableTextureFloats`) - that was prioply in disabled state by default, and was blocking patented features.
- [x] Moved old `enableTextureFloats` trigger key to `mesa-darwin` and enabled it. As it is `8.0.3` - 2012 version fossil. So I kept its current old state, and also enabled the floating point textures there.
- [x] Cleaned-up top-level `mesa_drivers` from `enableTextureFloats = true;`, because it now enabled by default.
- [x] Updated `mesa` `8.1.2` -> `8.1.3`.
- [x] Removed maintainer `eduarrrd` from all `nixpkgs` descriptions, since more than a year of inactivity.
- [x] Removed `grecurity` parts and patches from Mesa, since both got agreement from `vcunat` and `grsecurity` would not work in NixOS at nearest times. 

---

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
GitHub: https://github.com/NixOS/nixpkgs/pull/43378
base-commit: 5d3f5bb61e792ae96c45ac5d2efb5f779ffe0401
