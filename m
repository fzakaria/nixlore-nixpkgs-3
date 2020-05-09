From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Sat, 09 May 2020 02:48:44 +0000
Message-ID: <84232.c626093550@nixpkgs.nixlore.dev>
In-Reply-To: <84232@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#issuecomment-626093550
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

!

from https://wiki.qt.io/New_Features_in_Qt_5.14 :
 - New Features (within existing modules)
  - Qt Core
    - [QTBUG-14150](https://bugreports.qt.io/browse/QTBUG-14150) Qt is now relocatable, i.e. it's possible to move the Qt installation without breaking functionality or loading of plugins.

So, previous behaviour perfectly matched what Nix produces when building Qt: at build time, absolute paths to libraries are determined. Now, however, if conditions are "favorable", Qt defaults to just remembering where libQt5Core.so is, and tries to find the rest relative to it. Which doesn't work, since we split qtbase in what, in my ignorance, seems like a pretty weird way.

qtbase.bin contains lib/qt-qtversion/plugins/*, which includes, for example, the postgres plugin in sqldrivers/libqsqlpsql.so. However, qtbase.out is where lib/libQt5Core.so.5 lives.

What's probably happening, before stracing it (which could have been faster...), is that quassel is trying to look in qtbase.out/lib/qt-qtversion/sqldrivers.

Manually editing quasselcore's wrapper to have QT_PLUGIN_PATH pointing to qtbase.bin/lib/qtversion/plugins grants me a running quasselcore!

strace sort-of concurs, but it appears to be even dumber:

```strace
access("/nix/store/j1s2a86gb75l4mf29fvrdwbmgbbzi1b3-quassel-daemon-qt5-0.13.1/bin/sqldrivers/.", F_OK) = -1 ENOENT (No such file or directory)
```
(it then proceeds to die)

So, I tried to be smart and rebuild qt with the relocatable feature disabled, but I either failed to disable that correctly, or it was useless to do so. I'll leave another build running in case I messed something up with the conditionals, but I'll hopefully be sleeping when it's done.

As a last "lucid" thought: maybe the general way to fix this is to add QT_PLUGIN_PATH=qt(module).bin/lib/qtversion/plugins to wrap-qt-apps-hook for every module the app depends on? I couldn't grok how the hook worked exactly.
