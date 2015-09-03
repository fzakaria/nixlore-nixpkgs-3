From: "bdimcheff" <bdimcheff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome and xfce can't coexist due to conflicting desktopManagerHandlesLidAndPower
Date: Thu, 03 Sep 2015 19:41:44 +0000
Message-ID: <9641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9641
X-GitHub-Login: bdimcheff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the recent changes (#9590) to desktopManagerHandlesLidAndPower may prevent gnome3 and xfce from being enabled simultaneously due to conflicting definitions of that variable.  I would assume that any time 2 desktop managers have different values here, they can't be enabled at the same time.

```
error: The option `services.xserver.displayManager.desktopManagerHandlesLidAndPower' has conflicting definitions, in `/path/to/nixpkgs/nixos/modules/services/x11/desktop-managers/gnome3.nix' and `/path/to/nixpkgs/nixos/modules/services/x11/desktop-managers/xfce.nix'.
(use ‘--show-trace’ to show detailed location information)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9641
