From: "iliazlobin" <iliazlobin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: running kde5 applications without kde as desktop manager
Date: Wed, 06 Sep 2017 21:15:19 +0000
Message-ID: <13715.c327614751@nixpkgs.nixlore.dev>
In-Reply-To: <13715@nixpkgs.nixlore.dev>
References: <13715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13715#issuecomment-327614751
X-GitHub-Login: iliazlobin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have had the similar problem.

When I launched dolphin without KDE desktop manager with exported "XDG_CURRENT_DESKTOP=gnome" variable -
 everything was working good, the icons was visible. But when exported variable was equals "XDG_CURRENT_DESKTOP=kde", icons wasn't been visible.

Then I have been tracing system calls via 'strace' utility and have discovered, that dolphin application needs next resource:
`stat("/usr/lib/x86_64-linux-gnu/qt5/plugins/platformthemes/.", 0x7ffff0f3eeb0) = -1 ENOENT (No such file or directory)`

The content of this resource belongs to libqt5libqgtk2 package:
```
pc ~ # dpkg -S libqgtk2.so
	libqt5libqgtk2:amd64: /usr/lib/x86_64-linux-gnu/qt5/plugins/platformthemes/libqgtk2.so

pc ~ # dpkg -L libqt5libqgtk2
	/.
	/usr
	/usr/share
	/usr/share/doc
	/usr/share/doc/libqt5libqgtk2
	/usr/share/doc/libqt5libqgtk2/LGPL_EXCEPTION.txt
	/usr/share/doc/libqt5libqgtk2/changelog.gz
	/usr/share/doc/libqt5libqgtk2/changelog.Debian.gz
	/usr/share/doc/libqt5libqgtk2/copyright
	/usr/lib
	/usr/lib/x86_64-linux-gnu
	/usr/lib/x86_64-linux-gnu/qt5
	/usr/lib/x86_64-linux-gnu/qt5/plugins
	/usr/lib/x86_64-linux-gnu/qt5/plugins/platformthemes
	/usr/lib/x86_64-linux-gnu/qt5/plugins/platformthemes/libqgtk2.so
	
pc ~ # dpkg -s libqt5libqgtk2
	Package: libqt5libqgtk2
	Status: install ok installed
	Priority: optional
	Section: libs
	Installed-Size: 409
	Maintainer: Ubuntu Developers <ubuntu-devel-discuss@lists.ubuntu.com>
	Architecture: amd64
	Multi-Arch: same
	Source: qtbase-opensource-src
	Version: 5.6.1+dfsg-3ubuntu1~xenialoverlay1~4+fix1
	Replaces: libqt5gui5 (<< 5.4.1+dfsg-3~)
	Depends: libqt5gui5 (= 5.6.1+dfsg-3ubuntu1~xenialoverlay1~4+fix1), libc6 (>= 2.14), libglib2.0-0 (>= 2.12.0), libgtk2.0-0 (>= 2.24.0), libpango-1.0-0 (>= 1.14.0), libqt5core5a (>= 5.6.1), libqt5dbus5 (>= 5.0.2), libstdc++6 (>= 5), libx11-6, qtbase-abi-5-6-1
	Breaks: libqt5gui5 (<< 5.4.1+dfsg-3~)
```
But this package is deprecated, and something work was been done. The package libqt5libqgtk2  was been renamed to qt5-gtk-platformtheme since version 5.7.0. You can see this at changelog: http://metadata.ftp-master.debian.org/changelogs/main/q/qtbase-opensource-src/unstable_changelog
```
pc ~ # apt-file list qt5-gtk-platformtheme
qt5-gtk-platformtheme: /usr/lib/x86_64-linux-gnu/qt5/plugins/platformthemes/libqgtk3.so
qt5-gtk-platformtheme: /usr/share/doc/qt5-gtk-platformtheme/LGPL_EXCEPTION.txt
qt5-gtk-platformtheme: /usr/share/doc/qt5-gtk-platformtheme/changelog.Debian.gz
qt5-gtk-platformtheme: /usr/share/doc/qt5-gtk-platformtheme/copyright
```
One more package that you need to install is plasma-integration with its dependencies. It has neccessary library - KDEPlasmaPlatformTheme.so.
```
 plugins # dpkg -L plasma-integration
...
/usr/lib/x86_64-linux-gnu/qt5/plugins/platformthemes
/usr/lib/x86_64-linux-gnu/qt5/plugins/platformthemes/KDEPlasmaPlatformTheme.so
...
```
And now, in newest version of repo (zesty), if you want to see icons in dolphin, without KDE display manager, you must install
* qt5-gtk-platformtheme package - https://packages.ubuntu.com/zesty/qt5-gtk-platformtheme
* plasma-integration - https://packages.ubuntu.com/zesty/plasma-integration

Enjoy yourself!)
