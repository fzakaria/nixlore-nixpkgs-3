From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild infinite recursion
Date: Mon, 21 Apr 2014 12:25:40 +0000
Message-ID: <2340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2340
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit eda854d50f6515e introduced infinite recursion when doing nixos-rebuild:

```
building the system configuration...
error: infinite recursion encountered
```

This happens when enabling gnome3: `services.xserver.desktopManager.gnome3.enable = true`.
You can find the gnome3.nix module here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/gnome3.nix

Any hints on how to fix this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2340
