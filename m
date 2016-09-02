From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plan9port 2015-11-10 -> 2016-04-18
Date: Fri, 02 Sep 2016 19:53:02 +0000
Message-ID: <18228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18228
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
1. Review here: https://github.com/NixOS/nixpkgs/pull/18228/files?w=1
2. I've missed a few commits with the last one[1]. Sorry.
3. Restored the missing acme keybinding for linux. Macs already had command+c\z\x\v but the control+c\z\x\v ones were missing. Just ascii codes[2].
4. Full revision hash[3].
5. Some miscellaneous style changes.

I've tested rc, fontsrv, plumber sam & acme.

p.s. I have a plumber user service unit around but I'm not sure it's worth submitting. See comments.

References:
1. https://github.com/NixOS/nixpkgs/pull/18141
2. http://www.phanderson.com/C/ascii.html
3. https://plan9port.googlesource.com/plan9/+/35d43924484b88b9816e40d2f6bff4547f3eec47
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
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18228
base-commit: 67f2a005f6088c985489d1e42faf8478102ef13f
