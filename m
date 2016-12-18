From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Notifications not shown by default when using XFCE4
Date: Sun, 18 Dec 2016 19:49:06 +0000
Message-ID: <21266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21266
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When selecting XFCE as my desktop manager, I do not see any notifications by default, and there's no `org.freedesktop.Notifications` DBus service available. It appears that while `xfce.xfce4notifyd` is *installed* correctly, there's no corresponding service or anything else to make it run automatically with the rest of my system.

When running `xfce4-notifyd`, it appears to work fine, so the issue is limited to it not being run automatically.

### Steps to reproduce

The following is the relevant part of my system configuration, for selecting XFCE4:

```nix
    services = {
        xserver.desktopManager.xfce = {
            enable = true;
            thunarPlugins = with packages; [
                nixpkgs.xfce.thunar-archive-plugin
                nixpkgs.xfce.thunar_volman
            ];
        };

        # ...
    };
```

## Technical details

* System: 16.09.1272.81428dd (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 16.09.1272.81428dd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21266
