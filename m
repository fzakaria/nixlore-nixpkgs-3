From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Python tix module
Date: Wed, 04 Jan 2017 13:17:08 +0000
Message-ID: <21643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21643
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
 Being able to use the [tkinter.tix](https://docs.python.org/3.5/library/tkinter.tix.html) python module (which is in the standard library).
This is done in three parts:
* adding tk private headers to the dev output of the derivation (tcl private headers are already there) which are needed to build tix
* adding a tix package
* wrapping python to set the correct [TIX_LIBRARY](https://docs.python.org/3.5/library/tkinter.tix.html#using-tix) environment variable

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
Regarding testing : I rebuilt my whole system with those versions of cpython (my laptop has not enough ram to build pypy) and it has been working fine since then. I could not test extensively all the packages impacted by those changes. And of course I checked that the tkinter.tix module works.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21643
base-commit: 27660cfdc01c9a7481b4646285ab155cca784c38
