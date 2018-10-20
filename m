From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] debootstrap: fix up paths to {chroot,unshare}, small clean up
Date: Sat, 20 Oct 2018 17:42:08 +0000
Message-ID: <48754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48754
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #45915.

###### Motivation for this change

Not feeling strongly about the various clean ups; the minimal changes to make debootstrap work again are changing the `$CHROOT_CMD` variable and changing the script interpreter from `sh` to `bash`. Also the way the previous wrapper was implemented would retain references to gcc and various other build tools provided by stdenv.
Would be nice to have this in some form on 18.09 too as debootstrap on the release branch is also not functional ATM.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Haven't tested very extensively outside of building stable / unstable Debian chroot.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48754
base-commit: 2285503d54febf91831cbd747c475af8fa6ff054
