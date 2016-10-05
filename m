From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencv3: darwin compatibility
Date: Wed, 05 Oct 2016 14:53:37 +0000
Message-ID: <19261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19261
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The bulk of this change is the addition of darwin framework dependencies,
and that the 3rd party image format libraries all build from the OpenCV
source tree on darwin by default. We must manually prevent this, as
the in-tree OpenEXR library (at least) does not work properly.

The added bzip2 dependency when building contrib (a non-default option)
affects non-darwin systems, but is, I think, necessary for all
platforms.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19261
base-commit: f084274eeb745156641868f343b6c138f7cbb2b2
