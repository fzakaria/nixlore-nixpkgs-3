From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add GNOME Flashback support
Date: Thu, 10 Jan 2019 03:16:03 +0000
Message-ID: <47451.c452955745@nixpkgs.nixlore.dev>
In-Reply-To: <47451@nixpkgs.nixlore.dev>
References: <47451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47451#issuecomment-452955745
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to take into account that panel applets are not picked up from `XDG_DATA_DIRS` but from `GNOME_PANEL_APPLETS_DIR` environment variable ([source](https://gitlab.gnome.org/GNOME/gnome-panel/blob/b25f16c6077f383a2876512d280f20be10d5ac9a/gnome-panel/libpanel-applet-private/panel-applets-manager-dbus.c#L192-195)). We need to do something similar to what [MATE is doing](https://github.com/NixOS/nixpkgs/blob/0b96dc87406327b715dfc64bfb89f137a4425bbd/nixos/modules/services/x11/desktop-managers/mate.nix#L83).
