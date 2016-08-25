From: "palinek" <palinek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch Qt 5.4.1 to use XDG_CONFIG_DIRS in QSettings
Date: Thu, 25 Aug 2016 05:17:51 +0000
Message-ID: <7525.c242283249@nixpkgs.nixlore.dev>
In-Reply-To: <7525@nixpkgs.nixlore.dev>
References: <7525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7525#issuecomment-242283249
X-GitHub-Login: palinek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm... the enum is anonnymous and in private header (src/corelib/io/qsettings_p.h). The public enum is http://doc.qt.io/qt-5/qsettings.html#Scope-enum. I'm not much familiar with the Qt "private backward compatility" guidelines.

But there is also one problem with the QStandardPaths -> `standadLocations` (which is used by `locate`/`locateAll`) prepends to the `XDG_CONFIG_DIRS` also `XDG_CONFIG_HOME` https://github.com/qt/qtbase/blob/dev/src/corelib/io/qstandardpaths_unix.cpp#L346.
So to not make another workaround by removing it by hand, we need to enrich also the `QStandardPaths::standardLocation` (add a flag telling not to prepend the `writableLocation`). What do you think?
