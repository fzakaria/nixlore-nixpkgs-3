From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix FHSUserEnv blacklists
Date: Sun, 11 Nov 2018 15:39:43 +0000
Message-ID: <50235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50235
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

While attempting to package [yocto](https://www.yoctoproject.org/), which is a source based tool chain to build embedded Linux OSes I found it was downloading binaries to bootstrap compilation of Rust and other langs. I then switched to FHSUserEnv but my host `/lib` was still available within the chroot so binaries kept breaking because, I believe, a mismatch of glibc versions across chroot and host.

To make the chroot more pure, I have added `"lib", "lib64", "lib32", "sbin"` to the chroot blacklist.
I believe that Steam makes heavy use of this so I need to test that before merging.

Maybe it would be better to have a custom set of blacklists (or even whitelists) when creating this chroot? If that is preferable let me know and I'll try to implement.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50235
base-commit: 090bd931e1087948a29d48bf2f3b4297571af6c1
