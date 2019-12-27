From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome-flashback: add option to replace gnome-screensaver with xscreensaver
Date: Fri, 27 Dec 2019 06:32:01 +0000
Message-ID: <76540.rc361592422@nixpkgs.nixlore.dev>
In-Reply-To: <76540.patch.37636710ace9@nixpkgs.nixlore.dev>
References: <76540@nixpkgs.nixlore.dev> <76540.patch.37636710ace9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76540#discussion_r361592422
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix b/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix
> @@ -23,12 +23,14 @@
> [...]
> +, gnome-screensaver
>  }:
>  
>  let
>    pname = "gnome-flashback";
>    version = "3.34.2";
> -  requiredComponents = wmName: "RequiredComponents=${wmName};gnome-flashback;gnome-panel;org.gnome.SettingsDaemon.A11ySettings;org.gnome.SettingsDaemon.Color;org.gnome.SettingsDaemon.Datetime;org.gnome.SettingsDaemon.Housekeeping;org.gnome.SettingsDaemon.Keyboard;org.gnome.SettingsDaemon.MediaKeys;org.gnome.SettingsDaemon.Power;org.gnome.SettingsDaemon.PrintNotifications;org.gnome.SettingsDaemon.Rfkill;org.gnome.SettingsDaemon.ScreensaverProxy;org.gnome.SettingsDaemon.Sharing;org.gnome.SettingsDaemon.Smartcard;org.gnome.SettingsDaemon.Sound;org.gnome.SettingsDaemon.Wacom;org.gnome.SettingsDaemon.XSettings;";
> +  requiredComponents = wmName: withScreenSaverProxy: "RequiredComponents=${wmName};gnome-flashback;gnome-panel;org.gnome.SettingsDaemon.A11ySettings;org.gnome.SettingsDaemon.Color;org.gnome.SettingsDaemon.Datetime;org.gnome.SettingsDaemon.Housekeeping;org.gnome.SettingsDaemon.Keyboard;org.gnome.SettingsDaemon.MediaKeys;org.gnome.SettingsDaemon.Power;org.gnome.SettingsDaemon.PrintNotifications;org.gnome.SettingsDaemon.Rfkill${stdenv.lib.optionalString withScreenSaverProxy ";org.gnome.SettingsDaemon.ScreensaverProxy"};org.gnome.SettingsDaemon.Sharing;org.gnome.SettingsDaemon.Smartcard;org.gnome.SettingsDaemon.Sound;org.gnome.SettingsDaemon.Wacom;org.gnome.SettingsDaemon.XSettings;";

```suggestion
  requiredComponents = wmName: withScreenSaverProxy:
    let
      components = [
        wmName
        "gnome-flashback"
        "gnome-panel"
        "org.gnome.SettingsDaemon.A11ySettings"
        "org.gnome.SettingsDaemon.Color"
        "org.gnome.SettingsDaemon.Datetime"
        "org.gnome.SettingsDaemon.Housekeeping"
        "org.gnome.SettingsDaemon.Keyboard"
        "org.gnome.SettingsDaemon.MediaKeys"
        "org.gnome.SettingsDaemon.Power"
        "org.gnome.SettingsDaemon.PrintNotifications"
        "org.gnome.SettingsDaemon.Rfkill"
      ] ++ stdenv.lib.optionals withScreenSaverProxy [
        "org.gnome.SettingsDaemon.ScreensaverProxy"
      ] ++ [
        "org.gnome.SettingsDaemon.Sharing"
        "org.gnome.SettingsDaemon.Smartcard"
        "org.gnome.SettingsDaemon.Sound"
        "org.gnome.SettingsDaemon.Wacom"
        "org.gnome.SettingsDaemon.XSettings"
      ];
    in "RequiredComponents=${stdenv.lib.concatStringSep ";" components};";
```
