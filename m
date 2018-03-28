From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Make dbus look for .conf files in share/dbus-1/system.d/ too
Date: Wed, 28 Mar 2018 12:11:00 +0000
Message-ID: <37994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37994
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Some packages install their dbus config files to `share/dbus-1/system.d` instead
of `etc/dbus-1/system.d`, so look in both places.

Specifically this happens with `colord`, which [breaks the Night Light feature on Gnome Shell](https://github.com/NixOS/nixpkgs/pull/37613). A `nix-locate` search makes it clear that this location is uncommon, with `usbguard` being the only other package that uses it.

However it seems like this is a standard location according to the [dbus manual](https://dbus.freedesktop.org/doc/dbus-daemon.1.html) (my emphasis):
> This is intended to allow extension of the system bus by particular packages. For example, if CUPS wants to be able to send out notification of printer queue changes, it could install a file to **/usr/share/dbus-1/system.d** or **/etc/dbus-1/system.d** that allowed all apps to receive this message and allowed the printer daemon user to send it.

So instead of patching specific packages, looking for `.conf` files in `share/dbus-1/system.d` by default seems sane.

###### Things done

Running my system with the commit makes Night Light work

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37994
base-commit: 5caa22fe0a908ede1889d32fa773b9aef675a56e
