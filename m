From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yabause: 0.9.14 -> 0.9.15
Date: Sat, 08 Sep 2018 05:05:35 +0000
Message-ID: <46353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46353
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 + fixes for Qt 5.11 build.

###### Motivation for this change

#45960

This upgrades yabause to 0.9.15, disregarding the comment about how "0.9.5 only works with OpenGL 3.2 or later". This is because using the existing fixes for 5.11 is easier with a fresher codebase. The fix for Qt 5.11 upgrade is adapted from upstream, as noted in a comment.

cc @yegortimoshenko about the version upgrade. I'm not sure nixpkgs should mediate versions of the software provided by default.

It'll need cherry-picking to release-18.09

###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - ⬜ macOS
   - ⬜ other Linux distributions
- ⬜ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ⬜ Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- 🌶️ Tested execution of all binary files (usually in `./result/bin/`)
- ⬜ Determined the impact on package closure size (by running `nix path-info -S` before and after)
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

#44047 stops me from testing this on my still 18.03 box :/. Additionally, I don't have files to run to test it working.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46353
base-commit: bd55a78f6d15416a075a7efc79f179b13c0d9482
