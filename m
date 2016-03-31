From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] faust2lv2gui, an alternative version of faust2lv2:
Date: Thu, 31 Mar 2016 17:33:43 +0000
Message-ID: <14348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14348
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

cc @pmahoney 

---

Recently faust2lv2 V1.0 was released, which implements the option to
compile a plugin with a qt gui.

This makes the faust plugins in NixOS (*) much more useful, as all of
them currently have lot's of parameters in one big list, whereas with
this merged, the parameters will be neatly organized in groups (once I
update them to depend on this, of course).

faust2lv2 is developed and released separately from faust, but
occasionally merged into faust master, so using faust from git was the
easiest way to get this in NixOS.

(*) Disclaimer: All of those are currently written by me...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14348
base-commit: 0689ff157484409ee11d0b7481b1e14623f4bdda
