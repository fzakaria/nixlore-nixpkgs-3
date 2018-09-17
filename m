From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Fixes grub1 installer tests
Date: Mon, 17 Sep 2018 04:33:14 +0000
Message-ID: <46769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46769
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

For #45960, needs backport to 18.09.

This upgrades grub to the latest Debian patchset. Also tried updating to the latest Gentoo patchset, didn't work better.

Additionally, gcc6 is required for building grub1.

I'm not 100% positive on the method used to fix the installer test (creating /tmp after the partitioning), but 100% positive that it is the fix required. This was found by using `grub-install --debug` (through modfying the nixos grub installer script). (Note that `--debug` on `grub-install` FORCIBLY exits with error code `1`.)

* * *

As for: "what broke the build?", the switch to gcc7 was the initial breakpoint. At that moment, the grub1 build was failing.

Why the segfaults aren't visible in the failure logs? I thought I had found clues in #46763, but turns out that by validating whether gcc6 was required or not, I found out that my initial assumptions were wrong. Still an open question.

###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - 🆖 macOS
   - ⬜ other Linux distributions
- ✔️ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ⬜ Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- ✔️ Tested execution of all binary files (usually in `./result/bin/`)
- ⬜ Determined the impact on package closure size (by running `nix path-info -S` before and after)
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46769
base-commit: c8cc8d496d36c3b2264a383070d4f82ba8930c4e
