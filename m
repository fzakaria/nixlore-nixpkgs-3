From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard layout defaults to QWERTY in display managers
Date: Sun, 08 Apr 2018 16:35:49 +0000
Message-ID: <38481.c379563491@nixpkgs.nixlore.dev>
In-Reply-To: <38481@nixpkgs.nixlore.dev>
References: <38481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38481#issuecomment-379563491
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, for whats worth, SDDM does not respect the locale setting at all and uses en_US locale.

My locale settings in `configuration.nix`:
```
environment.systemPackages = with pkgs; [
...
kdeFrameworks.ki18n
...
];
...
i18n.consoleFont = "Lat2-Terminus16";
i18n.consoleKeyMap = "de";
  ##^ was "us"
i18n.defaultLocale = "ru_RU.UTF-8";
  ##^ was "en_US.UTF-8";
i18n.supportedLocales = [ "en_US.UTF-8/UTF-8" "ru_RU.UTF-8/UTF-8" "de_DE.UTF-8/UTF-8" ];
time.timeZone = "Europe/Berlin";
```

```
# localectl status
   System Locale: LANG=ru_RU.UTF-8
       VC Keymap: de
      X11 Layout: gb,de,ru
       X11 Model: pc104
     X11 Options: eurosign:e,variant:de
```
