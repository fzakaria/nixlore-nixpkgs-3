From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-panel should recognize installed applets
Date: Tue, 27 Aug 2019 06:34:48 +0000
Message-ID: <67545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67545
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Panel applets are being picked up from `GNOME_PANEL_APPLETS_DIR` environment variable in [one place](https://gitlab.gnome.org/GNOME/gnome-panel/blob/b25f16c6077f383a2876512d280f20be10d5ac9a/gnome-panel/libpanel-applet-private/panel-applets-manager-dbus.c#L192-195) and a completely hardcoded path in [another](https://gitlab.gnome.org/GNOME/gnome-panel/blob/b25f16c6077f383a2876512d280f20be10d5ac9a/gnome-panel/libpanel-applet-private/gp-applet-manager.c#L114).

First, we will need to patch the latter manager to use an environment variable as well.
Second, we will need to do something similar to what [MATE is doing](https://github.com/NixOS/nixpkgs/blob/0b96dc87406327b715dfc64bfb89f137a4425bbd/nixos/modules/services/x11/desktop-managers/mate.nix#L83). Or better, create [`gnome-panel-with-plugins`](https://github.com/NixOS/nixpkgs/issues/59344) derivation.

_Originally posted by @jtojnar in https://github.com/NixOS/nixpkgs/issues/47451#issuecomment-452955745_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67545
