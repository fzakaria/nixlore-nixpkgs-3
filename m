From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Changes needed by Reflex Platform
Date: Sun, 26 Feb 2017 04:37:13 +0000
Message-ID: <23199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23199
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Trying to get Reflex-Platform to use latest nixpkgs. This is a start. I need to test this more too.

These changes are derived from https://github.com/NixOS/nixpkgs-channels/compare/nixos-unstable...ryantrinkle:ghcjs-update

Some semantic differences between the original and my changes:

  * The original modified `ghcjs/ghcjs.patch` which was being used for all variations of GHCJS. Instead of changing that, I found that the changes only apply to ghcjsHEAD (which is using the `ghc-8.0` branch) and not the default ghcjs package. So I made `patches` configurable and `ghcjsHEAD` uses a different patch file.
  * [Here](https://github.com/NixOS/nixpkgs-channels/compare/nixos-unstable...ryantrinkle:ghcjs-update#diff-290b63a2b3b2ea74530c5e12f9e17c4eR55), if `ghcLibdir` was `null`, then `${libDir}/ghc_libdir_override` would end up being written as an empty file. I changed this so that it does not run this code at all when `ghcLibdir == null`.

cc @ryantrinkle @ElvishJerricco


###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23199
base-commit: 0c3afbd8a70d4edd8394c32dce7fdd14896bad46
