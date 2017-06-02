From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE 5 applications are slow
Date: Fri, 02 Jun 2017 11:39:24 +0000
Message-ID: <21345.c305762965@nixpkgs.nixlore.dev>
In-Reply-To: <21345@nixpkgs.nixlore.dev>
References: <21345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21345#issuecomment-305762965
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting okular 5 is still slowish and stats a zillion files. 2-4 seconds with SSD disk.

Running strace and grepping for "stat(.*icon" i get **433078** stat calls. (`XDG_DATA_DIRS` have 9 entries)

https://woboq.com/blog/qicon-reads-gtk-icon-cache-in-qt57.html mentions something about an optimization for icon lookup using the gtk icon cache

>How do I make sure the cache is used?
>
> Every time you install an application that adds or removes icons from one of the themes, the cache needs to be updated. Qt looks at the modification time of the directories, if any directory is newer than the cache, the cache will not be used. You need to run gtk-update-icon-cache after installing new icons, but most distributions take care of this for you.

I see that the cache file is present in /run/current-system/sw/share/icons/hicolor but okular still stats every icon variant in that root directory..d

EDIT: digging more:

https://github.com/qt/qtbase/blob/d1ea4813458b383e66ce4df69d1833b8b6a279c4/src/gui/image/qiconloader.cpp#L200

Checks that the cache is valid by checking timestamps of containing directory and all indexed directories. ~~Depending of what qt's lastModifed returns it might seem like some subdirectory is younger than the cache on my system: (preventing the cache from being used)~~ (lastModified return the "Modify" field which is the same for all files in the store)

    $ cd /run/current-system/sw/share/icons/hicolor
    $ stat 16x16 # snipped
    Modify: 1970-01-01 01:00:01.000000000 +0100
    Change: 2017-05-21 17:37:57.893701963 +0200
    $ stat index.theme
    Modify: 1970-01-01 01:00:01.000000000 +0100
    Change: 2017-05-21 17:37:57.891701952 +0200
 
#25762 is relevant for this
