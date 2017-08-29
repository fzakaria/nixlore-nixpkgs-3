From: "cobbal" <cobbal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] kupfer: init at 319
Date: Tue, 29 Aug 2017 22:58:44 +0000
Message-ID: <28719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28719
X-GitHub-Login: cobbal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Added a package for [kupfer](https://kupferlauncher.github.io/).

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I think that the closure is a little bloated, because I'm grabbing the $PYTHONPATH from the build environment instead of using the wrapPython scripts, but I couldn't figure out how to get them to work when the binaries are wrappers themselves.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28719
base-commit: a1dc9d9d3785e485e2e7f77a38699e09d79785fc
