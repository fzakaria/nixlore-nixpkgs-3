From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env silently collides propagated-user-env-packages
Date: Tue, 24 Oct 2017 19:18:17 +0000
Message-ID: <30775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30775
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

collisions that occur while trying to obey `nix-support/propagated-user-env-packages` are silently ignored

as an example:
```
[clever@laptop:~]$ cat /nix/store/xi66kayy945y4ycc6fim4bffap935d6x-wpa_gui-2.6/nix-support/propagated-user-env-packages 
 /nix/store/fhsiyhrssrzwdhx2dgy1ghadpmwq0lks-qtbase-5.9.0-bin
[clever@laptop:~]$ cat /nix/store/k60z1dnzw2vrp6hv3y79bbzd8w1zv218-wireshark-qt-2.4.1/nix-support/propagated-user-env-packages
/nix/store/w24yh0wxh1s4d8bq7qkgd65fmv4zmlbq-qtbase-5.9.1-bin ...
```
wpa-gui depends on 5.9.0
wireshark depends on 5.9.1
```
[clever@laptop:~]$ nix-store -qR .nix-profile | grep qt

[clever@laptop:~]$ 
```
nothing in my profile depends on anything QT related
```
[clever@laptop:~]$ nix-env -i /nix/store/xi66kayy945y4ycc6fim4bffap935d6x-wpa_gui-2.6
installing ‘wpa_gui-2.6’
[clever@laptop:~]$ ls -l .nix-profile/lib/qt-5.9
lrwxrwxrwx 1 root root 71 Dec 31  1969 .nix-profile/lib/qt-5.9 -> /nix/store/fhsiyhrssrzwdhx2dgy1ghadpmwq0lks-qtbase-5.9.0-bin/lib/qt-5.9
```
the 5.9.0 libraries are now in my profile
```
[clever@laptop:~]$ nix-env -i /nix/store/k60z1dnzw2vrp6hv3y79bbzd8w1zv218-wireshark-qt-2.4.1
installing ‘wireshark-qt-2.4.1’
[clever@laptop:~]$ ls -l .nix-profile/lib/qt-5.9
total 17
dr-xr-xr-x 11 root root 16 Dec 31  1969 plugins
[clever@laptop:~]$ ls -l .nix-profile/lib/qt-5.9/plugins/platforms/
total 2
lrwxrwxrwx 1 root root 104 Dec 31  1969 libqminimal.so -> /nix/store/fhsiyhrssrzwdhx2dgy1ghadpmwq0lks-qtbase-5.9.0-bin/lib/qt-5.9/plugins/platforms/libqminimal.so
```
the 5.9.0 libraries are still in my profile
```
[clever@laptop:~]$ wireshark 
Cannot mix incompatible Qt library (version 0x50900) with this library (version 0x50901)
```
and they break wireshark
```
[clever@laptop:~]$ nix-env -e wpa_gui
uninstalling ‘wpa_gui-2.6’
building path(s) ‘/nix/store/dxns08cqfyacwm5dahhzyb97f0kz9ggb-user-environment’
created 514 symlinks in user environment

[clever@laptop:~]$ wireshark 
```
removing wpa_gui restores the ability to run wireshark

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30775
