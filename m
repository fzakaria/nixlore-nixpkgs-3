From: "brodul" <brodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [NixOS] Xfce and i3 combination broken
Date: Mon, 26 Oct 2015 21:04:24 +0000
Message-ID: <10634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10634
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using  15.09 channel. 
### Problem

When the desktop initializes the `xfce4-session` and the `xfce4-power-manager` are not started. 
Meaning that the events like 'Suspend on lid close' are not working (no power manager). And the `nm-applet` is not started ( no xfce startup programs)
### Steps to reproduce:
- add this lines to `configuration.nix`

```
  services.xserver.desktopManager.xfce.enable = true;
  services.xserver.windowManager.i3.enable = true;
  services.xserver.windowManager.default = "i3";
```
- rebuild switch the configuration
- restart X server
### Possible solutions/workarounds:
- deleting xfce4 user settings (goodbye state) (does not help)
- configuring .i3 to start `nm-applet` (works)
- configuring .i3 to start `xfce4-power-manager` (does not work (lack of permissions in order to connect to DBUS) )

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10634
