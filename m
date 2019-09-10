From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium: 76.0.3809.132 -> 77.0.3865.75
Date: Tue, 10 Sep 2019 20:55:34 +0000
Message-ID: <68454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68454
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://chromereleases.googleblog.com/2019/09/stable-channel-update-for-desktop.html

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I tested `chromium` stable on an NVIDIA and a radeon machine; YouTube, gmail, WebGL, audio, Octane 2.0 are all working fine.

I noticed some [performance regressions with the UI](https://bugs.chromium.org/p/chromium/issues/detail?id=1003997) and [font bluriness in the bookmarks bar](https://bugs.chromium.org/p/chromium/issues/detail?id=1002717), but this is not worth holding back the update for.

`chromiumBeta` is the same version as stable and starts fine.

###### Notify maintainers

cc @bendlas

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68454
base-commit: 9cbc8f38a6a7a05336fdb68002f82133e13aba3b
