From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] R: 3.2.4 -> 3.3.2
Date: Fri, 25 Nov 2016 02:45:27 +0000
Message-ID: <20704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20704
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Updates R from 3.2.4 to 3.3.2
 
Unfortunately it seems as though the tests are broken upstream; I can't seem to get them to pass outside of the Nix store either. The failure seems to be related to dependency on the "MASS" package, which isn't available in the build environment (and the tests don't seem to attempt to install it). R-3.3.1 from the Gentoo ebuild fails in the same way.

Despite this the resulting interpreter seems to work, and reverse dependencies build and pass their tests.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20704
base-commit: 44122e2c0ffb264e56e09d8b40595b5b30177bb1
