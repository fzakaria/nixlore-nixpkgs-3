From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.wxPython: use buildPythonPackage
Date: Tue, 10 May 2016 16:08:57 +0000
Message-ID: <15362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15362
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is an attempt at using `buildPythonPackage` for building `wxPython`.

Building a wheel seems to work. The problem seems to be that `setup.py` is in a different folder, so we change to that folder. However, the wheel is now somewhere else and the `installPhase` looks in the wrong place. Therefore, we need to either override one of the phases, or we modify `buildPythonPackage` to output the wheel in a fixed location. Currently, it outputs it in a folder relative to where `python setup.py bdist_wheel` is run, which is non-standard in this case.

Related issue: #14914

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15362
base-commit: 53643f532a5eeaa19ea9800683c3853b7255d862
