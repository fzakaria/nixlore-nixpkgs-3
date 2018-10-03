From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/display-managers/startx: init
Date: Wed, 03 Oct 2018 15:21:13 +0000
Message-ID: <47773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47773
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This defines the `startx` dummy display manager that allows running X as a normal user.
The X server is started manually from a VT using `startx`.  It is possible to start multiple X sessions from different VTs.

Session startup commands must be provided by the user in `~/.xinitrc`, which is NOT automatically generated. This lack of integration with the `desktopManager` and `windowManager` settings and other NixOS options is intentional, to keep it simple and give users full control over their X session, independent of system-wide settings. 

Here's how I use it with my minimal dwm desktop:
```
  services.xserver = {
    enable = true;
    displayManager.startx.enable = true;
    desktopManager.default = "none";
    desktopManager.xterm.enable = false;
    windowManager.dwm.enable = true;  # as a convenient way to install the dwm package
  };
```

A minimal `~/.xinitrc` without any extra initialisations may look like:
```
exec dwm
```

###### Things done

- [x] writing this on a NixOS system using it.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47773
base-commit: 13c300df6cddfffbe6de697ead663bdbf16ddd79
