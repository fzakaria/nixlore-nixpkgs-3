From: "zraexy" <zraexy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma5.systemsettings can't load: kcm_splashscreen, kcm_desktoptheme, kcm_lookandfeel
Date: Sun, 02 Jul 2017 14:45:32 +0000
Message-ID: <27050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27050
X-GitHub-Login: zraexy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

System Settings cannot load `kcm_splashscreen`, `kcm_desktoptheme`, and `kcm_lookandfeel` when you go to their respective tabs.

Journal:
```
Jul 02 06:23:17 phoenix xsession[1533]: Error loading KCM plugin "kcm_splashscreen" "The shared library was not found."
Jul 02 06:23:17 phoenix xsession[1533]: The environment variable QT_PLUGIN_PATH might be not correctly set
Jul 02 06:23:17 phoenix xsession[1533]: Plugin search paths are ("/home/me/lib/qt-5.9/plugins", "/run/wrappers/lib/qt-5.9/plugins", "/etc/per-user-pkgs/me/lib/qt-5.9/plugins", "/home/me/.nix-profile/lib/qt-5.9/plugins", "/nix/var/nix/profiles/default/lib/qt-5.9/plugins", "/run/current-system/sw/lib/qt-5.9/plugins", "/nix/store/k7yy0jklv39y6zh62mix9x8l6x9m77lk-system-path/lib/kde4/plugins", "/nix/store/2jxzjifgc9if9lqrppg5k34qg89rwfvn-systemsettings-5.10.3-bin/bin")
Jul 02 06:23:17 phoenix xsession[1533]: org.kde.kcoreaddons: Error loading plugin "kcm_splashscreen" "The shared library was not found."
Jul 02 06:23:16 phoenix xsession[1533]: Error loading KCM plugin "kcm_desktoptheme" "The shared library was not found."
Jul 02 06:23:16 phoenix xsession[1533]: The environment variable QT_PLUGIN_PATH might be not correctly set
Jul 02 06:23:16 phoenix xsession[1533]: Plugin search paths are ("/home/me/lib/qt-5.9/plugins", "/run/wrappers/lib/qt-5.9/plugins", "/etc/per-user-pkgs/me/lib/qt-5.9/plugins", "/home/me/.nix-profile/lib/qt-5.9/plugins", "/nix/var/nix/profiles/default/lib/qt-5.9/plugins", "/run/current-system/sw/lib/qt-5.9/plugins", "/nix/store/k7yy0jklv39y6zh62mix9x8l6x9m77lk-system-path/lib/kde4/plugins", "/nix/store/2jxzjifgc9if9lqrppg5k34qg89rwfvn-systemsettings-5.10.3-bin/bin")
Jul 02 06:23:16 phoenix xsession[1533]: org.kde.kcoreaddons: Error loading plugin "kcm_desktoptheme" "The shared library was not found."
Jul 02 06:23:13 phoenix xsession[1533]: Error loading KCM plugin "kcm_lookandfeel" "The shared library was not found."
Jul 02 06:23:13 phoenix xsession[1533]: The environment variable QT_PLUGIN_PATH might be not correctly set
Jul 02 06:23:13 phoenix xsession[1533]: Plugin search paths are ("/home/me/lib/qt-5.9/plugins", "/run/wrappers/lib/qt-5.9/plugins", "/etc/per-user-pkgs/me/lib/qt-5.9/plugins", "/home/me/.nix-profile/lib/qt-5.9/plugins", "/nix/var/nix/profiles/default/lib/qt-5.9/plugins", "/run/current-system/sw/lib/qt-5.9/plugins", "/nix/store/k7yy0jklv39y6zh62mix9x8l6x9m77lk-system-path/lib/kde4/plugins", "/nix/store/2jxzjifgc9if9lqrppg5k34qg89rwfvn-systemsettings-5.10.3-bin/bin")
Jul 02 06:23:13 phoenix xsession[1533]: org.kde.kcoreaddons: Error loading plugin "kcm_lookandfeel" "The shared library was not found."
```

cc @ttuegel 
### Steps to reproduce

Have `services.xserver.desktopManager.plasma5.enable = true;` in `/etc/nixos/configuration.nix`.

`nixos-rebuild switch`

Open System Settings and click on `"Workspace Theme" > "Look And Feel"`, `"Workspace Theme" > "Desktop Theme"`, and `"Workspace Theme" > "Splash Screen"`.

## Technical details

* System: NixOS: 17.09pre110094.1add3519df (Hummingbird)
* Nix version: nix-env (Nix) 1.11.11
* Nixpkgs version: "17.09pre110094.1add3519df"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27050
