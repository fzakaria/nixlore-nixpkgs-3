From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] .version: don't read from `.version` and deduplicate `.version-suffix` references
Date: Tue, 24 Apr 2018 18:37:02 +0000
Message-ID: <39416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39416
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See commit messages for further details.
The following changes were done:

* Reverted newline fix I introduced this morning (using `fileContents` the problem doesn't exist anymore)
* Deduplicated suffix logic (reading `.version` and `.version-suffix` is implemented in `nixos/version` and `lib/trivial.nix`).
* Fixed `.version` reference in the `pkgs.osquery` derivation (using `stdenv.lib.nixpkgsVersion` now)

Running `nix-build nixos/release.nix` produces an output path with the proper version and suffix.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39416
base-commit: 1f34893553398a9c83140958fbe6e656acd785db
