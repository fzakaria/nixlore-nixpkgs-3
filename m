From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] man-db > man
Date: Thu, 10 Mar 2016 15:55:49 +0000
Message-ID: <13816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13816
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [ ] Built on platform(s): NixOS / OSX / Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Fixes issue #7269 and #13436

Installing `man_db` instead of `man` solves the escaping issues if PAGER is unset.

I suppose that we are using `man` by default because it's much smaller (228K vs 2.2M), it would be good to get a confirmation on that. The biggest difference is that man-db includes translated versions of the pages, we could strip them out and gain 1M back.

`man` is hosted at  http://primates.ximian.com/~flucifredi/man/ and hasn't seen any development lately. I can't reach the website at the moment.

`man-db` is hosted at http://man-db.nongnu.org/ and used by all the big distros (Arch, Debian, Gentoo, Fedora, ...).

Based on that I would recommend to remove the `man` package and use `man_db`. Then we can remove the PAGER environment variable (which is no set in any other distro I know of).

Still needs discussion and testing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13816
base-commit: 585a9c2fa75a4c3dd4223928eab522f91465c275
