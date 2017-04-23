From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: displayManager.gdm.autoLogin not working in NixOS 17.03
Date: Sun, 23 Apr 2017 17:17:21 +0000
Message-ID: <25156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25156
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
displayManager.gdm.autoLogin used to auto-login the given user, but after upgrading from NixOS 16.09 to 17.03, that feature stopped working. (I'm now being presented with the login screen and must select a user and type a password to get to the desktop.)

This is the relevant config snippet:

```
  services = {
    xserver = {
      enable = true;
      displayManager.gdm.enable = true;
      displayManager.gdm.autoLogin.enable = true;
      displayManager.gdm.autoLogin.user = "bjornfor";
      desktopManager.gnome3.enable = true;
    };
  };
```

After seeing this I booted back into the old 16.09 configuration. It works there. So I think we can rule out statefulness.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25156
