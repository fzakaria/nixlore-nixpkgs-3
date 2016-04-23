From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/23] windows improvements, mainly cross: linux -> mingw
Date: Sat, 23 Apr 2016 09:45:11 +0000
Message-ID: <14920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14920
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main point point of this is to make some particular packages cross-compile to mingw. I'll merge in a few days if there's noone interested.

A specific change that may be of interest is a kindof-replacement for RPATH on Windows: https://github.com/NixOS/nixpkgs/commit/6e7787e666c50558b5aa10ffcca8e6c0c9bc1ba3. It allows me to just `wine ./result-bin/bin/foo` on dynamically linked binaries. I activated that hook for cygwin as well, although I have only tested it on cross: linux -> mingw.

The linux non-cross stdenv is unchanged, but this PR is probably still a non-cross mass rebuild.

---
###### Things done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of **most** binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md), hopefully.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14920
base-commit: 48195dd2becfa820353e900ba05737b4fce1b466
