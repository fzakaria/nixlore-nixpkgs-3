From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lsb-release: init at 1.4
Date: Fri, 22 Apr 2016 17:14:28 +0000
Message-ID: <14901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14901
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is the lsb_release executable from https://sourceforge.net/projects/lsb/. Should probably be tested from someone on other linux distro.

Even if nixos is deliberately not LSB-compliant, it seems interesting to include this tool .
Making it useful on nixos requires including a /etc/lsb-release and possibly /etc/nixos-release on nixos.

some potentially relevant discussion and info: 

http://www.gossamer-threads.com/lists/gentoo/user/110551

http://linux.die.net/man/1/lsb_release

cc @grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14901
base-commit: f49b9fe9d9086dbdd6a1825fbbef6ba322a8b7cc
