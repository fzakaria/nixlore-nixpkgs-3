From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-settings-daemon is not on the PATH
Date: Sat, 21 Jan 2017 09:45:18 +0000
Message-ID: <21782.c274251281@nixpkgs.nixlore.dev>
In-Reply-To: <21782@nixpkgs.nixlore.dev>
References: <21782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21782#issuecomment-274251281
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use the xmonad window manager, and the way I get `gnome-settings-daemon` to start is by selecting the "gnome3 + xmonad" session in slim display manager.

You may be able to achieve a similar result with i3.

I have these settings:
```
services.xserver = {
  windowManager.xmonad.enable = true;
  windowManager.default = "xmonad";
  desktopManager.default = "none";
  desktopManager.gnome3.enable = true;
};
```
At login time, I press `F1` to cycle through sessions and make sure "gnome3 + xmonad" is selected.

Furthermore, in my `xmonad.hs` I must make a DBus call to register with the GNOME Session Manager. i3 may already do this however.
