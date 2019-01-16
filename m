From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glib.setupHook: fix gsettings-schemas location
Date: Wed, 16 Jan 2019 23:56:44 +0000
Message-ID: <54130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54130
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
GLib setup hook expects GSettings schemas to be installed in `${!outputLib}` and tries to move them to `gsettings-schemas/$name` subdirectory to prevent conflicts. But the schemas will only end up in the library output when the build system recognizes `makeFlags` set by the setup hook, and in that case the move is not necessary, since the flag already includes the subdirectory.

Normally, this is not an issue, since most packages relying on GSettings schemas either still use Autotools with `gsettings.m4`, or do not have a lib output set. But with the promulgation of multiple outputs in Nixpkgs and more and more projects switching to Meson, the issue will become increasingly common.

We first noticed this problem with nm-applet.

Closes https://github.com/NixOS/nixpkgs/issues/45043

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Tested building nm-applet and checked that the file is moved correctly and that path in the wrapper points to the correct output.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @worldofpeace @hedning

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54130
base-commit: cabe7d650613f1617988eb7750b8eca336181b81
