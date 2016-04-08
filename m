From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages_grsec.kernelHeaders: fix build
Date: Fri, 08 Apr 2016 07:38:55 +0000
Message-ID: <14530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14530
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Adds gmp, libmpc, mpfr, and bc for gcc plugin support.  Running 'make
prepare' before building turns out to be necessary.

I think the `preConfigure` step could be made unconditional, but I've made it conditional just to minimize the impact of this patch.

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14530
base-commit: ab58c22d6ad6c8c26c5c8b65e4f7be73158208e6
