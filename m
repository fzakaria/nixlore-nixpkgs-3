From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-bin icon symlinks broken
Date: Sat, 11 Aug 2018 11:24:55 +0000
Message-ID: <44893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44893
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ NIXPKGS_ALLOW_UNFREE=1 nix build nixpkgs.firefox-bin
$ file result/share/icons/hicolor/32x32/apps/firefox.png
result/share/icons/hicolor/32x32/apps/firefox.png: broken symbolic link to /nix/store/ybr18padw3r94g01q53drdr3cz6znxhf-firefox-release-bin-unwrapped-61.0.1/lib/firefox/browser/chrome/icons/default/default32.png
```
Due to a nix bug (nixos/nix#2344) this prevents normal installation in user profiles:
```
NIXPKGS_ALLOW_UNFREE=1 nix-env -f '<nixpkgs>' -iA firefox-bin
installing 'firefox-bin-61.0.1'
building '/nix/store/fm71d8mx21jqjcbgbfjg2q74g3zzk3dm-user-environment.drv'...
error: getting status of '/nix/store/ki91j9mk8s43768bbyq0g7cxy8anly4p-firefox-bin-61.0.1/share/icons/hicolor/128x128/apps/firefox.png': No such file or directory
builder for '/nix/store/fm71d8mx21jqjcbgbfjg2q74g3zzk3dm-user-environment.drv' failed with exit code 1
error: build of '/nix/store/fm71d8mx21jqjcbgbfjg2q74g3zzk3dm-user-environment.drv' failed
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.55, NixOS, 18.03.133065.e42c07d78a1 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.133065.e42c07d78a1, nixos-unstable-18.09pre140099.f53d22edd68"`
 - channels(linus): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44893
