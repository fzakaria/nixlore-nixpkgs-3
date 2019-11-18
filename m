From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fastjet-contrib: init at 1.042
Date: Mon, 18 Nov 2019 21:44:02 +0000
Message-ID: <73716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73716
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upcoming bump for `rivet` to version 3.0.2 requires fastjet-contrib as a new dependency.

The "fragile-shared" targets use used to enable build of a shared library. Additional "make" call were added in `postBuild` and `postInstall` because standard stdenv's features like `installTarget` would not work with these makefiles because "fragile-shared" targets are available in the main makefile, but not in submakefiles, so we can't build those when recursion is taking place.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73716
base-commit: 60e1709baefb8498103d598ca4f14ac39719d448
