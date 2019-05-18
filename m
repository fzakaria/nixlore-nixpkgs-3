From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] g2o: build g2o_viewer, libqglviewer: 2.6.3 -> 2.7.1
Date: Sat, 18 May 2019 04:36:32 +0000
Message-ID: <61655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61655
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I recently added a basic derivation for `g2o` in #61344, but this package was missing support for the graph viewer application (`g2o_viewer`). It also performed impure CPU feature (SSE) detection.

`g2o_viewer` requires `libqglviewer`, but the version currently in nixpkgs is too old, so this package was updated. This moved it from using Qt4 to using Qt5.

###### Things done

Updated `libqglviewer` to the latest version. It now uses Qt5 so it was moved to `libsForQt5`. There were no users of this package within nixpkgs. I did not add an alias because this change would almost certainly break any out of tree usage anyway due to the Qt upgrade.

I am not able to test the Darwin build, so it would be helpful if someone could ask ofborg to build it.

I added the `libqglviewer` dependency to `g2o` in order to build `g2o_viewer`. I also added a patch that removes an unnecessary reference to the compiler that was just used in a [debug message](https://github.com/RainerKuemmerle/g2o/blob/master/g2o/apps/g2o_cli/g2o.cpp#L174). Lastly, I added CPU feature tables as done in #59148. This prevents the build from impurely detecting SSE support on the build machine and potentially generating code that cannot run on all supported machines.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61655
base-commit: 619492c03ecfc6cde541a680a1ac1e5250584acc
