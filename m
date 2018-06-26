From: "glasserc" <glasserc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Window manager 'gnome3' not found
Date: Tue, 26 Jun 2018 02:49:00 +0000
Message-ID: <42602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42602
X-GitHub-Login: glasserc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to start gnome3 from an SDDM display manager fails. The SDDM display never goes away and the display appears "locked up".

The following messages show up in `.xsession-errors`:

```
Failure: Module initialization failed
Warning: The unit file, source configuration file or drop-ins of graphical-session.target changed on disk. Run 'systemctl --user daemon-reload' to reload units.
/nix/store/9xvnmjyr0bkgd0p9w864gl4m53ya5h8q-xsession: Window manager 'gnome3' not found.
dbus-update-activation-environment: warning: error sending to systemd: org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
```

I do not believe this is the same as #24298 because I do not see any error message about `gsd-datetime` segfaulting.

### Steps to reproduce

My [configuration.nix](https://github.com/NixOS/nixpkgs/files/2135381/configuration.nix.txt) with SDDM enabled.

## Technical details

nix-info:

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.51, NixOS, 18.09pre143771.a8c71037e04 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(ethan): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42602
