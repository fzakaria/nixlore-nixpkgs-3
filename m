From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium: enable vaapi/hw-accel
Date: Mon, 18 Mar 2019 01:35:09 +0000
Message-ID: <57837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57837
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds to the chromium derivations:
1. `useVaapi` - Includes the patch to enable vaapi-powered hardware acceleration for Linux by default.
   * enabled by default, following Fedora's steps here

I have tested with all revisions of the browser. You can see screenshots:

* **vaapi**:
  * [chromium-beta](https://user-images.githubusercontent.com/327028/54499723-24d85480-48d2-11e9-9ac6-38eac7f26208.png)
  * [chromium-dev](https://user-images.githubusercontent.com/327028/54499724-24d85480-48d2-11e9-9ee3-68bd840bf08a.png)
  * [chromium-stable](https://user-images.githubusercontent.com/327028/54499725-24d85480-48d2-11e9-9fc9-a5f32346e887.png)

# TESTING

I have built this exact branch (currently rebased on top of `nixos-unstable`, but targetting `master`).
```
export GDK_BACKEND=x11
export url='https://github.com/colemickens/nixpkgs/archive/chromium-upstream.tar.gz'
o=()
o+=("--option" "narinfo-cache-negative-ttl" "0")
o+=("--option" "binary-caches" "https://cache.nixos.org https://nixpkgs-wayland.cachix.org https://colemickens.cachix.org")
o+=("--option" "substituters" "https://cache.nixos.org https://nixpkgs-wayland.cachix.org https://colemickens.cachix.org")
o+=("--option" "trusted-public-keys" "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY= nixpkgs-wayland.cachix.org-1:3lwxaILxMRkVhehr5StQprHdEo4IrE8sRho9R9HOLYA= colemickens.cachix.org-1:oIGbn9aolUT2qKqC78scPcDL6nz7Npgotu644V4aGl4=")

# chromium
$(nix-build "${o[@]}" "${url}" -A chromium)/bin/chromium

# chromiumBeta
$(nix-build "${o[@]}" "${url}" -A chromiumBeta)/bin/chromium

# chromiumDev
$(nix-build "${o[@]}" "${url}" -A chromiumDev)/bin/chromium
```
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
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57837
base-commit: e2ac456f9a242ba3d3a9dc5b6810472f75b4133d
