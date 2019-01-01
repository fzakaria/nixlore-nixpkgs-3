From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: problems with colorful emoji fonts
Date: Tue, 01 Jan 2019 09:42:10 +0000
Message-ID: <53139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53139
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've installed emoji font ([my own](https://gist.github.com/wedens/ed9694027fe143ea4be8b2d159392d3e) twemoji-based derivation, but something like `twemoji-color-font` or `emojione` should also work). Colorful emojis are displayed correctly in termite, firefox, rofi, but they're not displayed in qt-based apps (e.g. qutebrowser, qterminal, otter-browser).

This problem doesn't reproduce in Arch linux. emoji font is correctly displayed in qutebrowser and qterminal, so there must be something specific to how nixos packages qt.

Note that I've set `fontconfig.penultimate.enable = false;` as it prevents emoji fonts from being used anywhere (which is another issue).

## Steps to reproduce

- make sure colorful emojis  are displayed in non-qt apps ~(e.g. visit https://emojipedia.org/ in firefox)~
- open https://emojipedia.org/ in qutebrowser. no colorful emojis are being displayed
- copy/paste some emoji (e.g. 🙁) to qterminal. it won't be displayed

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.90, NixOS, 18.09.1829.0396345b794 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1829.0396345b794, unstable-19.03pre164715.201d739b0ff"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53139
