From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Plymouth splash screen
Date: Wed, 06 Jul 2016 20:14:14 +0000
Message-ID: <16763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16763
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Because we can and it looks nice. Enable with `boot.plymouth.enable = true`.
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
###### TODO:
- [x] Test on various configurations. Notice that it's recommended to add your video driver module to `boot.initrd.kernelModules` -- for example `i915` for Intel;
- [ ] Make GDM smoothly appear after it (there is support but I haven't tried to enable it or test);
- [x] Test with LUKS (implemented password query but not tested, YubiKey too);
- [x] Better style (I've added our logo but haven't tweaked its size, colors etc.);
- [x] Test most likely broken emergency mode -- we patch out `plymouth quit` before it in our `systemd`;
- [x] Investigate if it's possible to show systemd service failures properly;
- [x] Fix stage-1 `fail`.
###### Implementation details:

This links various resources, including binary Plymouth plugins, to `/etc`. I've done this because we want to have trimmed resources package for including in initrd -- so in it not all plugins, themes etc are available.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16763
base-commit: dde259dfb5a0787b28e260da7575079bbabad6c3
