From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/21] Improve and standardize input methods
Date: Wed, 25 Nov 2015 07:37:47 +0000
Message-ID: <11254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11254
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Work in progress, please do not merge yet.
implementation of #11138 
## Status
### fcitx:
- [x] add nix module
- [x] fcitx-mozc: init at 2.17.2105.102
- [x] fcitx-hangul: init at 0.3.0
- [x] fcitx-chewing: init at 0.2.2
- [x] fcitx-table-other: init at 0.2.3
- [x] fcitx-m17n: init at 0.2.3
- [x] fcitx-qt5: init at 1.0.4
- [x] fcitx: 4.2.8.5 -> 4.2.9
- [x] group engines
### ibus:
- [x] group engines
- [x] refactor nix module
- [x] add ibus-hangul
- [x] add ibus-m17n
- [x] fix ibus-mozc licence
### Librairies:
- [x] ~~libchewing: init at 0.4.0~~ Cherry picked in master
### nabi:
- [x] add nix module
### uim:
- [x] add nix module
### Documentation:
- [x] add documentation for input methods
## Current issues
- ~~fcitx-anthy: any touch beside letters and numbers is inactive.~~ -> Fixed by upgrading `ibus-anthy` to 0.2.2.
- fcitx-configtool: fails to start fcitx-config-gtk3
- ~~fcitx-config-gtk3: "settings" button has no effect~~ -> Fixed by using `ibus-wrapper`
## Current packaging issues
- ibus-hangul:
  - ~~`ibus-hangul-setup tool` is giving runtime errors~~ Fixed by the use of `ibus-wrapper`
  - ~~toolbar icon missing, seems common to all ibus engines. Need more investigation.~~ -> fixed by adding `hicolor_icon_theme` to `ibus_wrapper`
- ~~sunpinyin:  lib, data, fcitx packaged separately. fcitx engine miss to find the dictionary file:
  looking for `/lib/sunpinyin/data/lm_sc.t3g` but data is in `/share/sunpinyin/lm_sc.t3g`~~ -> Splitting sunpinyin packaging in a future PR
## Testing
### preparing a custom nixpkgs
1. get a copy of `nixpkgs`
   
   ```
   git clone https://github.com/NixOS/nixpkgs.git
   cd nixpkgs
   ```
2. get this PR
   
   ```
   git fetch origin pull/11254/head:standardize-im
   ```
3. add nixpgs-channel as a remote and get `nixos-unstable`
   
   ```
   git remote add channels https://github.com/NixOS/nixpkgs-channels.git
   git fetch channels nixos-unstable
   git checkout nixos-unstable
   ```
4. create a test branch based on `standardize-im`
   
   ```
   git checkout standardize-im
   git branch test/11254
   ```
5. rebase `test/11254`
   
   ```
   git rebase --onto nixos-unstable master test/11254
   ```
   
   note: A few conflicts in `nixos/modules/module-list.nix` might happen.
### Fcitx

in `/etc/nixos/configuration.nix` add:

```
  i18n.inputMethod = {
    enabled = "fcitx";
    fcitx.engines = with pkgs.fcitx-engines; [ hangul mozc anthy chewing table-other ];
  };
```

and rebuild using the custom nixpkgs:

```
nixos-rebuild -I nixpkgs=/PATH/TO/CUSTOM/NIXPKGS switch
```

After restarting the X server, fcitx should be active.
note: mozc might require a computer reboot to work.
### IBus

in `/etc/nixos/configuration.nix` add:

```
  i18n.inputMethod = {
    enabled = "ibus";
    ibus.engines = with pkgs.ibus-engines; [ hangul mozc anthy ];
  };
```
### Uim

in `/etc/nixos/configuration.nix` add:

```
  i18n.inputMethod.enabled = "uim";
```
### nabi

in `/etc/nixos/configuration.nix` add:

```
  i18n.inputMethod.enabled = "nabi";
```

and rebuild using the custom nixpkgs:

```
nixos-rebuild -I nixpkgs=/PATH/TO/CUSTOM/NIXPKGS switch
```

After restarting the X server, ibus should be active.
note: mozc might require a computer reboot to work.
## Testing

Each input method and engine combination should be tested on as many applications toolkits as possible.

sample applications:
- Gtk2: `geany`
- Gtk3: `gnome3.gedit`
- Qt4: `kde4.kate`
- Qt5: `quasselClient_qt5`, `kde5.kate`
  - pyqt5: `qutebrowser`
- Elementary: `e19.terminology`
- wxWidgets: `filezilla`
- Java: `jedit`
### Test results

| IM | GTK2 | GTK3 | Qt4 | Qt5 | PyQt5 | Elementary | wxWidgets | Java |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Fcitx | ◯ | ◯ | ◯ | ◯ | ◯ | ◯ | ◯ | ◯ |
| Ibus | ◯ | ◯ | ◯ | ◯ | ◯ | ◯ | ◯ | ◯ |
| uim | ◯ | ◯ | ◯ | -- | -- | ◯ | ◯ | ◯ |
| nabi | ◯ | ◯ | ◯ | -- | -- | ◯ | ◯ | ◯ |

◯ working
X not working
-- not supported
#### Fcitx PyQt5

~~`fcitx-qt5` is using `qt55` but `pyqt5` is using `qt54`, will be fixed when `pyqt5` will be updated to `qt55`~~ -> Fixed
# Possible improvements
- The `ibus-wrapper` and `fcitx-wrapper` code (taken from pidgin plugins) feels like it could be improved.
# Updates
- 10 Feb: added ibus related commits
- 13 Feb fixed ibus icon issues, updated the testing section
- 17 Feb: added uim and nabi commits  
              resolved conflicts with release-notes
- 19 Feb: fixed typo in description (configure.nix -> configuration.nix)  
              removed module rename for `programs.ibus.enable`
- 20 Feb: added `fcitx-m17n` and `ibus-m17n`, updated the changelog accordingly

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11254
base-commit: 13b416765db46bc114c1fdc44ad00cf53b52040b
