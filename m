From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] perl: build deterministically
Date: Wed, 15 Aug 2018 12:36:44 +0000
Message-ID: <45064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45064
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* removes a uname, username and date mention in the output
* resets the hash seed for the build
* sets configuration date to $SOURCE_DATE_EPOCH

###### Motivation for this change
As it is, Perl does not build deterministically because some information about the build system as well as the build date is written to the output. This patch seeks to remedy this situation.

###### Things done

- [x] Tested using sandboxing
- Built on platform(s)
   - [x] NixOS (x86-64 and ppc64le)
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` (I have no time to rebuild *all of nixpkgs*)
- [ ] Tested execution of all binary files (only those used in the build of further packages, e. g. the bootstrap files or a NixOS system)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45064
base-commit: 2d381653e280c9b4907620b7dfa5e036edd143b7
