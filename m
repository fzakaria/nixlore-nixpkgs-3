From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/32] Qt: purify plugin paths, unify Linux and Darwin builders
Date: Fri, 28 Apr 2017 11:02:40 +0000
Message-ID: <25285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25285
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Motivation

1. Qt applications are quite fragile in the face of mis-versioned plugins installed to the system or user environment. This is a particular problem with platform plugins because Qt attempts to load every platform plugin it can find. This problem is mitigated by allowing Qt to search only its installation path and explicitly specified paths for platform plugins.
2. The Linux and Darwin builders have diverged significantly. This is remedied in part by unifying the patchsets used by each system.

### Testing

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I have no ability to test these changes on Darwin. If I recall correctly, @copumpkin and @acowley have worked on Qt-on-Darwin in the past; could you take a look?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25285
base-commit: 32b8512e54b864ecf8c2b1e115c1a3f18e90a8c3
