From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] 389-ds-base: fix compilation
Date: Mon, 18 Apr 2016 20:20:34 +0000
Message-ID: <14805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14805
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [X] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Multiple outputs in openldap made this package confused. Remove the explicit reference to the openldap library and let configure sort it out. Note, I did not confirm functionality merely that the package built OK and verified that it links to the expected openldap libraries using `ldd`.

CC maintainer: @wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14805
base-commit: b4bf4327097265d855ad04f09759bd2eeb73aed1
