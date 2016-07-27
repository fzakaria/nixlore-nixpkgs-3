From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] motif: init at 2.3.6 & nedit: 5.6 -> 5.6a
Date: Wed, 27 Jul 2016 22:23:45 +0000
Message-ID: <17322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17322
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

lessfit was abandoned circa 2012 when motif was released as lgpl. There's a big bright red banner in the site explaining this: http://lesstif.sourceforge.net/

Wanting to test the toolkit against an existing package, I tried using nedit. Unfortunately its tarball was missing so that had to be fixed first.

Finally, I've added the nwm module. It's untested, but at least it serves as a placeholder.

Incidentally, I've also tested xpdf to work but haven't PRed it for now since I can't test the motif package and xpdf on darwin.

p.s. I'm presenting the changes as individual commits instead of 2- 3separate PRs considering the obscurity of the packages in question.
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17322
base-commit: c7860cae1a4b54f4b54339142472f00f861fa055
