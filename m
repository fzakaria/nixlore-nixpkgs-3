From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Flatten nested kdeWrappers
Date: Wed, 28 Dec 2016 14:00:59 +0000
Message-ID: <21466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21466
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Takes a stab at https://github.com/NixOS/nixpkgs/issues/21345. With this nested `kdeWrapper`ed packages are flattened into one symlink tree, saving disk space.

As @FRidh suggested we now use this in KDE5 service with a new option `extraPackages`. I've moved all the wrapped packages from the big list (there are not too many of them; is this right?).

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Tested with this configuration:
```
{
  services.xserver.enable = true;
  services.xserver.desktopManager.kde5.enable = true;
  services.xserver.desktopManager.kde5.enableQt4Support = true;
  hardware.bluetooth.enable = true;
  hardware.pulseaudio.enable = true;
  powerManagement.enable = true;
  networking.networkmanager.enable = true;
  services.colord.enable = true;
  services.samba.enable = true;

  users.extraUsers.root.password = "";
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21466
base-commit: 93cabca3bd8207682246122fa4c735b1bc6b8022
