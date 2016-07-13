From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] systemd-bootchart
Date: Wed, 13 Jul 2016 00:40:24 +0000
Message-ID: <16902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16902
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I was looking at possibility of implementing this as per [mailing list question](http://thread.gmane.org/gmane.linux.distributions.nixos/20984), became motivated, this and that and I ended up implementing most of the thing ~_^.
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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

TODO:
- [x] Testing that it produces desired results (returned SVG seems suspicious to me because it shows no processes);
- [ ] Ensuring that kernel config change is okay; let's ping Eelco once we've made sure that this actually works. FWIW, `SCHEDSTATS` is already enabled in Ubuntu (tested first-hand), Fedora (as per [this bug](https://bugzilla.redhat.com/show_bug.cgi?id=1013225)) and Arch ([config](https://git.archlinux.org/svntogit/packages.git/tree/trunk/config.x86_64?h=packages/linux)). People at Fedora's bugtracker suggest that there's no visible performance impact, and this generally seems useful.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16902
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
