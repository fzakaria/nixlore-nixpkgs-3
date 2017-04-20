From: "lambdax-x" <lambdax-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: login manager (slim, lightdm) does not start the window manager
Date: Thu, 20 Apr 2017 22:05:01 +0000
Message-ID: <25068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25068
X-GitHub-Login: lambdax-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Login from slim or lightdm won't start the window manager since the last upgrade on my system. The session is instantly closed and throws me back to the login manager.

Apparently lightdm does not find xmonad (from journalctl):

```
Apr 20 23:46:13 shannon systemd[1]: Started User Manager for UID 1000.
Apr 20 23:46:14 shannon xsession[1269]: /nix/store/yr6xa4hrmai4n85sg1mbjjd4r540hw68-xsession: Window manager 'xmonad'' not found.
Apr 20 23:46:14 shannon xsession[1269]: /nix/store/yr6xa4hrmai4n85sg1mbjjd4r540hw68-xsession: Desktop manager '/nix/store/yr6xa4hrmai4n85sg1mbjjd4r540hw68-xsession 'none' not found.
Apr 20 23:46:14 shannon lightdm[1118]: pam_unix(lightdm:session): session closed for user * 
Apr 20 23:46:14 shannon lightdm[858]: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
Apr 20 23:46:14 shannon lightdm[1327]: pam_unix(lightdm-greeter:session): session opened for user lightdm by (uid=0)
Apr 20 23:46:14 shannon systemd[1]: Created slice User Slice of lightdm.
```

Here is the configuration I use:

```
services.xserver = {
  enable = true;
  synaptics.enable = false;
  displayManager.lightdm.enable = true;
  desktopManager.xterm.enable = false;
  windowManager.xmonad.enable = true;
  windowManager.xmonad.enableContribAndExtras = true;
};
```

### Steps to reproduce

- login via slim or lightdm
- get kicked

## Technical details

* System: NixOS: 17.03.1016.c558d093ab (Gorilla)
* Nix version: 1.11.8
* Nixpkgs version: 17.03.1016.c558d093ab

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25068
