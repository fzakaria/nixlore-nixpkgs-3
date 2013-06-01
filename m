From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improve Qt4 and update QtCreator
Date: Sat, 01 Jun 2013 08:48:33 +0000
Message-ID: <579.c18785822@nixpkgs.nixlore.dev>
In-Reply-To: <579@nixpkgs.nixlore.dev>
References: <579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579#issuecomment-18785822
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is important to differentiate the Qt library used by QtCreator and  the one used to develop with.
Firstly, the developerBuild option is, IMHO, badly named by the trolls ( ~~Trolltech~~ ~~Nokia~~ Digia/QtProject developers). It just copies Qt's private headers to its install directory. As far as I know, it is only required for building QtCreator. Anyway, you can read [how it has been written on ArchLinux](https://projects.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/qt4-private-headers) , it may be an alternative solution to the one I used which would allow to have the same Qt derivation (not full) than regular Qt apps.

Also, I did not enabled the docs, demos and examples in QtCreator's definition only because I personally don't want to use them but because this IDE relies on the detected qmake at runtime (plus eventual side-by-side Qt installations regarding its user) which may be different of the one used to build it. Which means that even when activating the docs, demos and examples in order to be build inputs of QtCreator you would not have them displayed in the IDE. The only solution is to add the Qt version(s) you want in your environment's packages. Not activating by default the docs, demos and examples is also a voluntary choice because the -developer-build option is apparently not used anymore to build QtCreator when based on Qt 5. So when most apps will be based on Qt5, results will be the same as in my 1st paragraph: QtCreator will use the exact same derivation as regular Qt apps.

About the gstreamer/qt related issue, it seems that [the version 1.X is not yet supported](http://qt-project.org/forums/viewthread/21995). It seems that using a version <1.0 should do the trick...

Thanks for your feedback :smiley:
