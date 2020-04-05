From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/50] gnuradio: 3.7.13.4 -> 3.7.14.0 & more
Date: Sun, 05 Apr 2020 21:48:49 +0000
Message-ID: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Motivation for this change

Address most of the ideas in #82263 without introducing gnuradio 3.8 yet.

# Things done

- [x] Add `gnuradio.plugins.` attribute set which has all of the old `gr-*` gnuradio plugins / blocks.

## Gnuradio

cc @bjornfor @fpletz

- [x] Add many enable / disable flags along with some dependencies cleanup.
- [x] Use a separate wrapper derivation which uses `symlinkJoin`.
- [x] Add 2 more build flavors - 1 with all features enabled and another with most features but no gui

## `gr-*` plugins

cc @mog @markuskowa @bjornfor @the-kenny

- [x] Use src appropriate for gnuradio version used.
- [x] Add aliases which throw a message suggesting to use the new attribute `gnuradio.plugins.*`.

## `qradiolink`

cc @markuskowa

- [x] **Try** to update to latest version, along with testing a new rebuild but that failed, see https://github.com/qradiolink/qradiolink/issues/67

## `inspectrum`

cc @mog

- [x] Use the new appropriate build flavor of gnuradio as dependency.

## `gnss-sdr`

- [x] Add myself as maintainer (it lacked a maintainer before this change).
- [x] Fix python unfound issue with build (no idea how it was able to build before).

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using ~~`nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`~~ `nix-build -A`.
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

# Last Notes

- There should some TODO comments with questions, I'll be happy to hear an opinion regarding these small decisions.
- Although this PR is big, I tried as hard as I could to make it easy as possible to review. Maintainers please use the commit log to see what changes were made in your domain, I prefixed each commit with the relevant package.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84401
base-commit: ce419005bbc2e7e701519458916ef1cca54bc6ed
