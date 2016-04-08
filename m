From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libsamplerate, libdvdcss: fix darwin build
Date: Fri, 08 Apr 2016 13:13:07 +0000
Message-ID: <14534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14534
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

I started with intent to get Handbrake building on darwin, but that turned our more difficult than anticipated. It seems to pretty heavily depend on Xcode.

I did manage to fix these two in the process, though. They build for me locally just fine. The nox-review fails for me while building doxygen, which seems pretty unrelated.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14534
base-commit: 400910c1f75d28b283eb4ed42e243bbad4062734
