From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "kcm_energyinfo" not found
Date: Thu, 27 Jul 2017 20:47:34 +0000
Message-ID: <27697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27697
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Cannot open the "Energy Information" kcm module.

When opening from KInfoCenter via the terminal, this error is displayed:
```
$ kinfocenter
org.kde.kcoreaddons: Error loading plugin "kcm_energyinfo" "The shared library was not found." 
Plugin search paths are ("/home/bill/lib/qt-5.9/plugins", "/run/wrappers/lib/qt-5.9/plugins", "/etc/per-user-pkgs/bill/lib/qt-5.9/plugins", "/home/bill/.nix-profile/lib/qt-5.9/plugins", "/nix/var/nix/profiles/default/lib/qt-5.9/plugins", "/run/current-system/sw/lib/qt-5.9/plugins", "/nix/store/9dfprhkki6r6kk00l5cryv8jf44p468r-fcitx-with-plugins-4.2.9.1/lib/qt4/plugins", "/nix/store/ixpwvj5lbfmlp1xc5s0p1kpnngkrdli8-system-path/lib/kde4/plugins", "/nix/store/lcxhrgc2f7xkgly35cia54hzspakf2n6-kinfocenter-5.10.3/bin") 
The environment variable QT_PLUGIN_PATH might be not correctly set
Error loading KCM plugin "kcm_energyinfo" "The shared library was not found."
```

### Steps to reproduce
1. Open terminal
2. Type `kinfocenter` and press enter
3. Select the tree item "Energy Information" on the left side
4. Observe that the error message "The shared library cannot be found..." being displayed on the main display area
5. Go back to the terminal, and observe the error message pasted above, under "Issue description" 

## Technical details

* System: 17.09pre111388.00512470ec (Hummingbird)
* Nix version: nix-env (Nix) 1.11.13
* Nix channel: nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27697
