From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for 2D monitor layouts
Date: Fri, 01 May 2026 01:37:52 +0000
Message-ID: <32514.c4357310956@nixpkgs.nixlore.dev>
In-Reply-To: <32514@nixpkgs.nixlore.dev>
References: <32514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32514#issuecomment-4357310956
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not implemented in 8 years and unlikely to land: `xrandrHeads` still hardcodes "right of" chaining (`nixos/modules/services/x11/xserver.nix:165-183`), and X11 is the legacy path -- 2D layouts are now better handled via autorandr, per-DE display settings (KDE/GNOME), or Wayland tools like kanshi. The `monitorConfig` field can inject arbitrary `Section "Monitor"` options as a workaround, though it conflicts with the auto-generated `RightOf`. Closing as stale.
