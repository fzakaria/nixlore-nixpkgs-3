From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spacefm: sudo and gksu fixes #15758 and license update
Date: Fri, 01 Jul 2016 15:48:26 +0000
Message-ID: <16650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16650
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/NixOS/nixpkgs/issues/15758
and license change from GPL3 to GPL3+ ( https://github.com/IgnorantGuru/spacefm/blob/master/COPYING )

~~https://github.com/NixOS/nixpkgs/issues/183~~ doesn't apply here. SpaceFM depends on real bash features.

I've also added a module to install _SpaceFM_ and modify _spacefm.conf_ by adding the following in _configuration.nix_:

```
  programs.spacefm.enable = true;
```

Additionally, the default settings can be overridden with:

```
  programs.spacefm.settings = {
    tmp_dir = "/tmp";
    terminal_su = "${pkgs.sudo}/bin/sudo";
    graphical_su = "${pkgs.gksu}/bin/gksu";
  };
```

It borrows common declarations from other modules. It relieves the _SpaceFM_ package from it's dependencies on sudo and gksu as discussed in the https://github.com/NixOS/nixpkgs/issues/15758 while allowing their replacement in the module without recompilation.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/16650
base-commit: def310df459f649a4ce2df8b7ba19aa8e4d5af58
