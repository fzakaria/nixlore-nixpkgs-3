From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sddm : boot.cleanTmpDir = true makes login impossible
Date: Thu, 14 Jan 2016 05:34:24 +0000
Message-ID: <12375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12375
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I express :

```
services.xserver.desktopManager.kde5.enable = false;
services.xserver.displayManager.sddm.enable = true;
services.xserver.displayManager.kdm.enable = false;
services.xserver.desktopManager.kde4.enable = true;
services.xserver.desktopManager.xfce.enable = true;
```

in configuration.nix sddm starts and the greeter appears.
However, when I place the caret inside the input box, type the password for the user account and press enter; nothing at all happens. The same applies if I select an xfce or kde4 session using the greeter.
I found sddm complaining about QIODevice: :write(QLocalSocket): device not open in journalctl.

So the issue is that I cannot login to any desktop if I enable sddm as the default display manager.
I am using the latest from unstable master's entire tree up to commit https://github.com/NixOS/nixpkgs/commit/a1be498630f5dcaeb45a5e44cc5a5c415db07dd9
I have tried deleting /var/lib/sddm.
I have tried switching between the open source radeon and ati_unfree display drivers.
If anyone could shed some light on this it would be a great help.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12375
