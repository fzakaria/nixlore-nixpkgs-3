From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] octave: Use qt5 and other improvements
Date: Tue, 11 Feb 2020 21:13:19 +0000
Message-ID: <79864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79864
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- QT4 is deprecated both here and upstream.
- Fix https://github.com/NixOS/nixpkgs/issues/57900
- Close https://github.com/NixOS/nixpkgs/pull/57950 Which was meant to fix #57900
- Fix octave's ability to solve ODEs.

###### Things done

Sundials was added a new version ~~2.7.5~~ 2.7.0 named `sundials_2` - this is the version GNU octave needs so it'll be able to solve ODEs, according to the configure report.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### ccs:

- @matthiasbeyer who originally wanted this to be done in #57950.
- @aanderse who's a devoted reviewer who was involved in #57950.
- @lsix who also wanted this done.
- @raskin - octave's maintainer.
- @flokli & @idontgetoutmuch - sundials maintainers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79864
base-commit: ea79a830dcf9c0059656da7f52835d2663d5c436
