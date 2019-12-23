From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rofi doesn't display hicolor icons
Date: Mon, 23 Dec 2019 01:37:48 +0000
Message-ID: <76196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76196
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When using rofi with icons enabled, applications icons stored in `share/icons/hicolor` aren't shown. However, icons installed under `share/pixmaps` display as expected.

**To Reproduce**
Steps to reproduce the behavior:
1. Install an application that only has hicolor icons (firefox, emacs, ...) 
2. Run rofi with icons enabled: `rofi -show-icons -modi drun -show drun`

**Expected behavior**
Icons from the hicolor theme should be displayed if they are available.

**Screenshots**
![rofi](https://user-images.githubusercontent.com/382041/71330229-b2983e80-24f9-11ea-93a4-6998b9c1fdef.png)

**Additional context**
I've narrowed down the issue to one of rofi's dependencies: https://github.com/sardemff7/libnkutils/blob/8adccd3b1b33b2a9a29dd12a7e686907bbafc5d4/src/xdg-theme.c#L506-L529.

It looks like it expects the file `share/icons/hicolor/theme.index`, and since this file doesn't exist, the icon theme won't load. I'm not sure if it would be better to add `theme.index` or patch the library.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.87, NixOS, 20.03pre204199.3140fa89c51 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre204199.3140fa89c51"`
 - channels(kira): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: rofi
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76196
