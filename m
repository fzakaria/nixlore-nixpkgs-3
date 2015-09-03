From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Remove desktopManagerHandlesLidAndPower
Date: Thu, 03 Sep 2015 20:06:31 +0000
Message-ID: <9642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9642
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After #9590 my configuration.nix broke:
```
  services.xserver.desktopManager.kde4.enable = true;
  services.xserver.desktopManager.gnome3.enable = true;

The option `services.xserver.displayManager.desktopManagerHandlesLidAndPower' has conflicting definitions, in <...>
```
On further research it seems that no desktop managers need this workaround anymore, because they implemented it themselves:
https://bugs.kde.org/show_bug.cgi?id=307412 (both 4 and 5)
https://bugzilla.xfce.org/show_bug.cgi?id=11767
http://sourceforge.net/p/enlightenment/mailman/message/31299858/
https://github.com/xbmc/xbmc/blob/master/xbmc/powermanagement/linux/LogindUPowerSyscall.cpp

So just remove it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9642
base-commit: a8bf17e4931e8565868b535e40cf2462e03ca928
