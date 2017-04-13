From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openshot-qt: 2.2.0 -> 2.3.1
Date: Thu, 13 Apr 2017 08:16:51 +0000
Message-ID: <24868.c293823810@nixpkgs.nixlore.dev>
In-Reply-To: <24868@nixpkgs.nixlore.dev>
References: <24868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24868#issuecomment-293823810
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I simplified the wrapper code a little bit, but loading the xcb plugins remains an error on master.
When applying `export QT_DEBUG_PLUGINS=1` in my shell, I get the following error:

https://gist.github.com/Mic92/7c73214090560627222040abc9a48545

```
QLibraryPrivate::loadPlugin failed on "/nix/store/6jc5hqvbszzkdmb3q2qgxydlny6ivjrg-qtbase-5.6.2/lib/qt5/plugins/platforms/libqxcb.so" : "Cannot load library /nix/store/6jc5hqvbszzkdmb3q2qgxydlny6ivjrg-qtbase-5.6.2/lib/qt5/plugins/platforms/libqxcb.so: (/nix/store/6jc5hqvbszzkdmb3q2qgxydlny6ivjrg-qtbase-5.6.2/lib/libQt5XcbQpa.so.5: symbol _ZNK14QPlatformTheme14fileIconPixmapERK9QFileInfoRK6QSizeF6QFlagsINS_10IconOptionEE, version Qt_5 not defined in file libQt5Gui.so.5 with link time reference)"
```

looks like version mismatch, but i cannot tell why.
@ttuegel Do you have more insights?
