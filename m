From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fcitx-qt5 is not working with qt55 applications
Date: Fri, 20 May 2016 06:34:20 +0000
Message-ID: <15569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15569
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`fcitx` is not working in `qt55` applications.

This is probably caused because the fcitx qt5 module, `fcitx-qt5`, is using `qt56` (as being a part of `kde5` package set).

This effect is that fcitx is not working in applications that use `qt55.callPackage` such as `calibre` or `qutebrowser`.
### Steps to reproduce

Enable fcitx and try a qt55 application.
## Technical details
- System: 16.09.git.a71cc6a (Flounder)
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre83796.d541e0d
## Workaround

Use iBus as a replacement.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15569
