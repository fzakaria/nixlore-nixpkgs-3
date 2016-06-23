From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] networkmanager: cleanup
Date: Thu, 23 Jun 2016 21:20:08 +0000
Message-ID: <16467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16467
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

NetworkManager was updated in #16412 . 
- Upstream dropped the dependency on avahi-autoipd
- There were a few unused things in the expression
- Upstream is working on replacing dbus_glib with gio's native dbus support. NM itself (and some plugins) can be built without dbus_glib. But if you want libnm-glib (deprecated) you still need dbus_glib. Since nm-applet still used libnm-glib we have to build the legacy api :disappointed:
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @obadz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16467
base-commit: a48f1472f56b660e898e7c8e8475fbc390c64126
