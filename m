From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document autoLogin setup and/or improve default behaviour
Date: Mon, 18 Sep 2017 09:43:34 +0000
Message-ID: <29526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29526
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As far as I can see it isn't explained in the manual how to set up autoLogin for a X11 session. It took me quite a while to get it working as expected. In my case it might have been complicated by using i3, but I needed to set defaults for the windowsManager and desktopManager as well. E.g.

```
xserver = {
      enable = true;

      displayManager.lightdm = {
        enable = true;
        autoLogin.enable = true;
        autoLogin.user = "foo";
      };

      windowManager.i3.enable = true;
      desktopManager.default = "none";
      windowManager.default = "i3";
    };
};
```

If only one displayManager and one windowManager is enabled, I'd expect the defaults to be set to automatically. The setup above seems unnecessarily verbose.

Also esp. unexpected was that the default of desktopManager.default is xterm. Is there any scenario (besides no having windowManager installed/configured) where that is helpful?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29526
