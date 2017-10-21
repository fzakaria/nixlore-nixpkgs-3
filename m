From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some icons (SVG?) are not displayed in Xfce in 16.09beta172
Date: Sat, 21 Oct 2017 22:35:09 +0000
Message-ID: <18536.c338437009@nixpkgs.nixlore.dev>
In-Reply-To: <18536@nixpkgs.nixlore.dev>
References: <18536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18536#issuecomment-338437009
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have this issue, for example, with `xfce.xfce4-power-manager_gtk3`:

![screenshot_2017-10-21_22-31-32](https://user-images.githubusercontent.com/1643293/31856416-fee6b2b8-b6af-11e7-99d2-6f6964677695.png)

```
[chronos@yegatool:~]$ cat /run/current-system/sw/share/applications/xfce4-power-manager-settings.desktop 
[Desktop Entry]
Version=1.0
Name=Power Manager
Comment=Settings for the Xfce Power Manager
Exec=xfce4-power-manager-settings
Icon=xfce4-power-manager-settings
Terminal=false
Type=Application
Categories=XFCE;GTK;Settings;DesktopSettings;X-XFCE-SettingsDialog;X-XFCE-HardwareSettings;
NotShowIn=GNOME;KDE;Unity;
StartupNotify=true
X-XfcePluggable=true
X-XfceHelpComponent=xfce4-power-manager
X-XfceHelpPage=start
[chronos@yegatool:~]$ ls /run/current-system/sw/share/icons/hicolor/scalable/status/xfce4-power-manager-settings.svg 
/run/current-system/sw/share/icons/hicolor/scalable/status/xfce4-power-manager-settings.svg
```

If I copy some raster icon over to `~/.local/share/icons/hicolor/32x32/status/xfce4-power-manager-settings.png`, it will appear in the applications menu. I've also tried adding `librsvg` to `xfce.xfce4panel_gtk3` `buildInputs`, didn't help.

NixOS version: 18.03pre118287.0ce09afcfa (Impala), latest `nixos-unstable`
Config: https://github.com/yegortimoshenko/overlay/blob/master/modules/profiles/machines/yegatool.nix
