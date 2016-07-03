From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Python: use buildEnv for application, remove PYTHONPATH wrapper
Date: Sun, 03 Jul 2016 07:55:33 +0000
Message-ID: <16672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16672
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I got the following idea to make Python applications work, without wrapping all scripts with a wrapper that sets PYTHONPATH. In this PR I introduce a function that builds a `python.buildEnv` for the chosen Python application, and then another derivation that symlinks only the scripts of the application, but then via the `buildEnv`. This works because `python.buildEnv` sets `PYTHONHOME`.

Eventually, I will want to put this function in the `passthru` of the interpreter and have a `python.packages` and a `python.applications` with the latter mapping this function to `python.packages`.
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

@RonnyPfannschmidt this might be of interest to you.

Replaces #16668

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16672
base-commit: fe01f1c66ba3fd962187c1f4d30b992ae6016ee7
