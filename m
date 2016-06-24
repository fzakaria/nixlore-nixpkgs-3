From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/gnome-desktop: add missing dbus service for color configuration
Date: Fri, 24 Jun 2016 20:17:54 +0000
Message-ID: <16482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16482
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Make the color configuration part of the GNOME Control Center work.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Specifically, add "colord" to services.dbus.packages and
systemd.packages (yes, we also have to add the .service file).

Fixes this (line wrapped):

```
  $ gnome-control-center
  [... click on the "Color" item ...]
  (gnome-control-center:3977): color-cc-panel-WARNING **: \
    The name org.freedesktop.ColorManager was not provided by any .service files
```

With this patch applied, the above warnings are not printed and the GUI
shows some devices that can be managed (my printer). Without this patch
the GUI is empty.

(cups will also complain in the journal with a similar message when
doing print jobs, without this patch.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16482
base-commit: 46b07b335b18819626afea21b9caec35aac3cca6
