From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (Some?) KDE apps not usable outside of full kde install
Date: Sun, 06 Sep 2015 16:03:41 +0000
Message-ID: <9680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9680
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Some e.g. okular, gwenview cannot open files from cmd args but not in-app (error dialog: "Could not open /p/t/foobar"). gwenview loses browsing and thumbnailing capabilities.
2. All (e.g. above + okteta) are missing (oxygen) icons.

This doesn't occur if `services.xserver.desktopManager.kde4.enable = true` (same for kde5).

A quick search found kdewrapper but it doesn't seem to be applied to core(?) KDE packages.

Pinging maintainer @ttuegel (I believe).

Example output from gwenview:
```
Could not find drkonqi at /nix/store/0cv53qzh2vjpvflapa8ay48za4m4i6hp-kcrash-5.10.0/lib/libexec/drkonqi
Icon theme "oxygen" not found.
kf5.kiconthemes: Couldn't find current icon theme, falling back to default.
Icon theme "oxygen" not found.
Error: standard icon theme "oxygen" not found!
Invalid pixmap specified.
QTimeLine::setDuration: cannot set duration <= 0
"URL cannot be listed
trash:/"
Couldn't start kglobalaccel from org.kde.kglobalaccel.service: QDBusError("org.freedesktop.DBus.Error.ServiceUnknown", "The name org.kde.kglobalaccel was not provided by any .service files")
Invalid pixmap specified.
QTimeLine::setDuration: cannot set duration <= 0
Invalid pixmap specified.
QTimeLine::setDuration: cannot set duration <= 0
Invalid pixmap specified.
QTimeLine::setDuration: cannot set duration <= 0
"URL cannot be listed
trash:/"
Couldn't start kded5 from org.kde.kded5.service: QDBusError("org.freedesktop.DBus.Error.ServiceUnknown", "The name org.kde.kded5 was not provided by any .service files") , falling back to running kbuildsycoca5
kf5.kservice.sycoca: Trying to open ksycoca from "/home/e/.cache/ksycoca5"
Invalid pixmap specified.
QTimeLine::setDuration: cannot set duration <= 0
ui/ui_standards.rc not found in ("/home/e/.config", "/home/e/.nix-profile/etc/xdg", "/nix/var/nix/profiles/default/etc/xdg", "/run/current-system/sw/etc/xdg")
"URL cannot be listed
trash:/"
"URL cannot be listed
trash:/"
Could not generate thumbnail for file "file:///home/e/"
Could not generate thumbnail for file "file:///"
mCurrentMainPageId == 'StartMainPageId'
```
Output from okular:
```
okular(27918)/kdeui (KIconLoader): Error: standard icon theme "oxygen" not found! 

okular(27918)/kdeui (KIconLoader): Error: standard icon theme "oxygen" not found! 

okular(27918) KPixmapSequence::Private::loadSequence: Invalid pixmap specified. 
okular(27918) KPixmapSequence::Private::loadSequence: Invalid pixmap specified. 
okular(27918) KPixmapSequence::frameSize: No frame loaded 
okular(27918) KPixmapSequence::Private::loadSequence: Invalid pixmap specified. 
okular(27918) KPixmapSequence::frameSize: No frame loaded 
okular(27918) KPixmapSequence::Private::loadSequence: Invalid pixmap specified. 
okular(27918) KPixmapSequence::frameSize: No frame loaded 
okular(27918) KPixmapSequence::Private::loadSequence: Invalid pixmap specified. 
okular(27918) KPixmapSequence::frameSize: No frame loaded 
okular(27918) KPixmapSequence::Private::loadSequence: Invalid pixmap specified. 
okular(27918) KPixmapSequence::frameSize: No frame loaded 
okular(27918) KPixmapSequence::Private::loadSequence: Invalid pixmap specified. 
okular(27918) KPixmapSequence::frameSize: No frame loaded 
okular(27918)/kdecore (trader) KServiceTypeTrader::defaultOffers: KServiceTypeTrader: serviceType  "okular/Generator"  not found 
okular(27918)/kdecore (KConfigSkeleton) KCoreConfigSkeleton::writeConfig:
okular(27918)/kdecore (KConfigSkeleton) KCoreConfigSkeleton::writeConfig:
okular(27918)/kdecore (KConfigSkeleton) KCoreConfigSkeleton::writeConfig:
okular(27918)/kdecore (KConfigSkeleton) KCoreConfigSkeleton::writeConfig:
okular(27918)/kdecore (KConfigSkeleton) KCoreConfigSkeleton::writeConfig:
okular(27918) KMimeTypePrivate::ensureXmlDataLoaded: Missing <comment> field in "text/plain.xml" 
okular(27918)/kdecore (trader) KServiceTypeTrader::defaultOffers: KServiceTypeTrader: serviceType  "ThumbCreator"  not found 
okular(27918)/kdecore (trader) KServiceTypeTrader::defaultOffers: KServiceTypeTrader: serviceType  "ThumbCreator"  not found 
okular(27918)/kdecore (trader) KServiceTypeTrader::defaultOffers: KServiceTypeTrader: serviceType  "ThumbCreator"  not found 
okular(27918)/kdecore (trader) KServiceTypeTrader::defaultOffers: KServiceTypeTrader: serviceType  "ThumbCreator"  not found 
okular(27918) KSambaSharePrivate::isSambaInstalled: Samba is not installed!
okular(27918) KSambaSharePrivate::isSambaInstalled: Samba is not installed!
okular(27918)/kdecore (trader) KServiceTypeTrader::defaultOffers: KServiceTypeTrader: serviceType  "ThumbCreator"  not found 
okular(27918)/kdecore (trader) KServiceTypeTrader::defaultOffers: KServiceTypeTrader: serviceType  "ThumbCreator"  not found 
okular(27918)/kdecore (trader): KMimeTypeTrader: couldn't find service type "okular/Generator" 
Please ensure that the .desktop file for it is installed; then run kbuildsycoca4. 
okular(27918)/okular (app) Okular::Document::openDocument: No plugin for mimetype '"text/plain"'.
okular(27918)/kdecore (trader): KMimeTypeTrader: couldn't find service type "okular/Generator" 
Please ensure that the .desktop file for it is installed; then run kbuildsycoca4. 
okular(27918)/okular (app) Okular::Document::openDocument: No plugin for mimetype '"text/plain"'.
okular(27918): Couldn't start knotify from knotify4.desktop:  "Could not find service 'knotify4.desktop'." 

okular(27918)/kdeui (KNotification) KNotification::slotReceivedIdError: Error while contacting notify daemon "The name org.kde.knotify was not provided by any .service files" 
okular(27918) KPixmapSequence::Private::loadSequence: Invalid pixmap specified. 
okular(27918) KPixmapSequence::frameSize: No frame loaded 
okular(27918) KPixmapSequence::Private::loadSequence: Invalid pixmap specified. 
okular(27918) KPixmapSequence::frameSize: No frame loaded 
okular(27918) KPixmapSequence::Private::loadSequence: Invalid pixmap specified. 
okular(27918) KPixmapSequence::frameSize: No frame loaded
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9680
