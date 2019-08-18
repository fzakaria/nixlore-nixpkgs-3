From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Sun, 18 Aug 2019 07:59:38 +0000
Message-ID: <47764.c522300360@nixpkgs.nixlore.dev>
In-Reply-To: <47764@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#issuecomment-522300360
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello I can confirm that with the following:
```
  # Enable the X11 windowing system.
  services.xserver.enable = true;
  services.xserver.layout = "esrodk,es,dk,ro";
  services.xserver.xkbModel = "esrodk";
  services.xserver.extraLayouts.esrodk = {
    description = "Spanish layout with romanian and danish diacritics";
    languages = ["spa"];
    symbolsFile = /etc/nixos/esrodk;
  };

  # Select internationalisation properties.
  i18n = {
    consoleFont = "Lat2-Terminus16";
    consoleUseXkbConfig = true;
    defaultLocale = "ro_RO.UTF-8";
    supportedLocales = [ "en_US.UTF-8/UTF-8" "ro_RO.UTF-8/UTF-8" "da_DK.UTF-8/UTF-8" "es_ES.UTF-8/UTF-8" ];
  };
```
configuration in configuration.nix I can use "esrodk" as default in a tty terminal... but still does not work in gnome.
And I believe the reason for this is the missing human-friendly name in the xkeyboard-config-2.27/share/X11/xkb/rules/evdev.lst ... as I only have a few days experience with nixos I don't know how to test my theory/debug further.

localectl ouputs the following now:
```
System Locale: LANG=ro_RO.UTF-8
       VC Keymap: /nix/store/k43rdd6m1c1b713xisynkqmqi45j18km-xkb-console-keymap
      X11 Layout: esrodk,es,dk,ro
       X11 Model: esrodk
     X11 Options: terminate:ctrl_alt_bksp
```

Update: I fixed the human-friendly name issue in this commit... https://github.com/dasj19/nixpkgs/commit/87ec211ce009c04e827dbe9df76173fadd5d5fde however I'm still trying to get it working in gnome.
