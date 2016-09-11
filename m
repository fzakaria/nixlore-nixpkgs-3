From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mandb: fix apropos
Date: Sun, 11 Sep 2016 23:27:54 +0000
Message-ID: <18521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18521
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

apropos was broken.
###### Instructions

For building the system's database, _su -l root -c mandb_.
For a per-user db, write a _~/.manpath_ with something like this:

```
MANPATH_MAP /home/luser0/.nix-profile/bin   /home/luser0/.nix-profile/share/man
MANPATH_MAP /home/luser0/.nix-profile/sbin  /home/luser0/.nix-profile/share/man
MANDB_MAP   /home/luser0/.nix-profile/share/man /home/luser0/var/cache/man

```

And execute _mkdir -p /home/luser0/var/cache/man & mandb -u_.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18521
base-commit: 300adc84580c7fdc35112052f168aa714eca977d
