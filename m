From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib, treewide: Add missing MIPS arches, and fix existing usage
Date: Tue, 20 Feb 2018 22:24:11 +0000
Message-ID: <35247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35247
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just the barest minimum so that nixpkgs can recognize mips/mipsel as systems - although required for building individual derivations for MIPS boards, it is not sufficient if you want to actually build NixOS or even the majority of the nixpkgs collection on those targets.

###### Motivation for this change

For me this is necessary so that I can build MIPS binaries for NixWRT.  I don't expect it to have any other effect.

(I note in passing that there is an existing system `mips64el` which has `bits = 32` set, which seems ... odd. Perhaps it's for a  system with a 64 bit kernel and 32 bit userland, but I haven't touched it)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35247
base-commit: e9fdcc9662557a57241150967ff5b9676d88d673
