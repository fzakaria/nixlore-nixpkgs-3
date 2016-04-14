From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt4.8: darwin compatibility
Date: Thu, 14 Apr 2016 21:29:00 +0000
Message-ID: <14705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14705
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
- Supplies the necessary system frameworks.
- Specifies the mac clang platform
- Adds `NIX_LDFLAGS` to linker flags

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14705
base-commit: e758611191a7c1ca1a77f3fdd52e54f03c0594cf
