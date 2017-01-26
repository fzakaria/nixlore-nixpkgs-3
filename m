From: "dancek" <dancek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] illum: init at 0.4
Date: Thu, 26 Jan 2017 14:08:09 +0000
Message-ID: <22175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22175
X-GitHub-Login: dancek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There seemed to be no easy/automatic solution in NixOS to get the screen brightness adjustment keys working. At least in the case that BIOS doesn't handle them and you run a simplistic system without KDE/GNOME/XFCE. [Illum](https://github.com/jmesmon/illum) is a simple daemon that listens to brightness keys and adjusts the screen backlight. Probably useful for other people, too.

Tested by running `nix-build -A 'config.systemd.units."illum.service".unit'`, copying the resulting service definition to `/run/systemd/system` and running the service.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22175
base-commit: 9e299acf873285e30008588ac3e21cda12f865fb
