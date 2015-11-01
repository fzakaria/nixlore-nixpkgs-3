From: "demin-dmitriy" <demin-dmitriy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xfce4-pulseaudio-plugin: init at 0.2.3
Date: Sun, 01 Nov 2015 05:03:28 +0000
Message-ID: <10771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10771
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added pulseaudio volume control xfce panel plugin.

A couple notes about this:
1. This plugin requires gtk3 so I added packages `libxfce4ui_gtk3` and `xfce4panel_gtk3` to `pkgs.xfce` and left `libxfce4ui` and `xfce4panel` to use gtk2. I am not sure that was the right move. It's tempting to enable gtk3 in those packages by default but I am not sure and I'd like to hear what others think about this. One of the problems with leaving both gtk2 and gtk3 versions is that most of the users who want to use `xfce4_pulseaudio_plugin` will need to add `xfce.xfce4panel = pkgs.xfce.xfce4panel_gtk3` to their `packageOverrides` because it's what nixos configuration uses when desktopManager is xfce.
2. This plugin has optional dependencies on `libnotify` and `keybinder` to enable volume change notifications and volume control with multimedia buttons on keyboard. When they both enabled plugin essentially replicates behavior of xfce4-volumed which runs on startup by default. Most users will want to disable xfce4-volumed after installing this plugin. A nice thing about pulseaudio-plugin compared to xfce4-volumed is that it respects default output device setting that is set in pavucontrol and controls volume of that device. That's why I enabled these dependencies by default.

Tested locally. Note, that because `xfce4panel` currently looks for plugins only in `/run/current-system/sw/lib/xfce4/panel/plugins/` it's required that this package is installed system-wide (as well as all other xfce4-panel plugins).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10771
base-commit: 42fffee9da91db117bc382dff17890cf78944b54
