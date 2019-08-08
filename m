From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt plugin error on VirtualBox
Date: Thu, 08 Aug 2019 07:17:07 +0000
Message-ID: <66314.c519399060@nixpkgs.nixlore.dev>
In-Reply-To: <66314@nixpkgs.nixlore.dev>
References: <66314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66314#issuecomment-519399060
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a strange twist to the error message

```
ls /nix/store/gi43qbg7ar3k9lb55rm5w2y2771my704-qtbase-5.9.7-bin/lib/qt-5.9/plugins/platforms                                                ~
libqminimal.so  libqoffscreen.so  libqvnc.so  libqxcb.so
➜  ~ QT_QPA_PLATFORM_PLUGIN_PATH=/nix/store/gi43qbg7ar3k9lb55rm5w2y2771my704-qtbase-5.9.7-bin/lib/qt-5.9/plugins/platforms VirtualBox            ~
Qt WARNING: Could not find the Qt platform plugin "xcb" in "/nix/store/gi43qbg7ar3k9lb55rm5w2y2771my704-qtbase-5.9.7-bin/lib/qt-5.9/plugins/platforms"
Qt FATAL: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: minimal (from /nix/store/gi43qbg7ar3k9lb55rm5w2y2771my704-qtbase-5.9.7-bin/lib/qt-5.9/plugins/platforms), offscreen (from /nix/store/gi43qbg7ar3k9lb55rm5w2y2771my704-qtbase-5.9.7-bin/lib/qt-5.9/plugins/platforms), vnc (from /nix/store/gi43qbg7ar3k9lb55rm5w2y2771my704-qtbase-5.9.7-bin/lib/qt-5.9/plugins/platforms), xcb (from /nix/store/gi43qbg7ar3k9lb55rm5w2y2771my704-qtbase-5.9.7-bin/lib/qt-5.9/plugins/platforms).

[1]    2132 abort      QT_QPA_PLATFORM_PLUGIN_PATH= VirtualBox
```
