From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plan9port: use C compiler from Nix
Date: Wed, 03 Jul 2019 14:24:17 +0000
Message-ID: <64252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64252
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install script was escaping the Nix environment on Mac OS by using
`xcrun -sdk macos clang` as its C compiler.  Using the Nix compiler
required declaring the necessary frameworks as inputs and patching
build scripts to assume MacOS 10.10 (and not try to detect).

So cached derivations prior to this would probably not work on all
intended target machines.

This *might* also fix installCheck on Darwin on Hydra.

Other minor fixes:

* Pass the number of build cores to the plan9port `mk`.
* Use NIX_CFLAGS_COMPILE/NIX_LDFLAGS instead of trying to synthesize
  something like them.

###### Motivation for this change

Mac builds were not passing installCheck.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Sandboxing

Sandboxing on NixOS works.

I've tried to get this to work with Sandboxing on Mac OS, and this PR improves the situation, but it can't find some of the Apple impure deps when doing so (namely frameworks).  I'm not sure if they are supposed to be supported for sandboxing, and it looks like a lot to investigate now, so I left it this way.

###### Patches

Two of the four patches (using `$TMPDIR` and adding a needed `AUTOFRAMEWORK`) were submitted as upstream pull requests.  The other two are too specific, though I hope to later make a PR to plan9port that will add an install option to PIN the
OS X version, obsoleting one patch.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64252
base-commit: ddc8398e7f1693235cf6fd538f5b836b7415d85a
