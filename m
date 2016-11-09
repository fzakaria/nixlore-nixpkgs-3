From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] displayManager, windowManager, desktopManager: use extensible option types
Date: Wed, 09 Nov 2016 02:54:42 +0000
Message-ID: <20271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Use extensible option types for xserver displayManager, windowManager and desktopManager options.
This should allow easier xserver configuration and modules.

- [x] displayManager
- [x] windowManager
- [x] desktopManager
- [ ] All test passing
- [x] Documentation
- [x] Backward compatibility

---

Note: This PR content allow to setup Xserver by only setting required options, related options will automatically get adapted defaults. For example, to set `plasma5` it was required to set the following:

```nix
{
  services.xserver.enable = true;
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;
}
```

Now the following will have the same result:

```nix
{
  services.xserver.desktopManager.select = [ "plasma5" ];
}
```

Setting plasma5 as the desktop manager will automatically select `sddm` as display manager and enable the X server.

Note: The desktop managers and window managers are a list because it is possible to enable multiple at the same time. In that case the first entry in the list is considered as the default.

cc: @edolstra @nbp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20271
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
