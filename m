From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt 5.6 applications SIGSEGV at start
Date: Wed, 15 Jun 2016 19:36:43 +0000
Message-ID: <16255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16255
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Seems https://github.com/NixOS/nixpkgs/pull/16092 broke a few Qt packages (qtox and ipe at least)

Backtrace from qtox follows. Pay attention to where it goes from qtbase-5.6.0 to 5.6.1.

```
#0  0x00007fffda9b13f2 in ?? ()
   from /nix/store/jimyv15i5qksw6304s45c3ihlpys0xv3-qtbase-5.6.0/lib/qt5/plugins/platforms/../../../libQt5XcbQpa.so.5
#1  0x00007fffda99e9b0 in ?? ()
   from /nix/store/jimyv15i5qksw6304s45c3ihlpys0xv3-qtbase-5.6.0/lib/qt5/plugins/platforms/../../../libQt5XcbQpa.so.5
#2  0x00007fffda99eb09 in ?? ()
   from /nix/store/jimyv15i5qksw6304s45c3ihlpys0xv3-qtbase-5.6.0/lib/qt5/plugins/platforms/../../../libQt5XcbQpa.so.5
#3  0x00007fffda994145 in QXcbConnection::QXcbConnection(QXcbNativeInterface*, bool, unsigned int, char const*) ()
   from /nix/store/jimyv15i5qksw6304s45c3ihlpys0xv3-qtbase-5.6.0/lib/qt5/plugins/platforms/../../../libQt5XcbQpa.so.5
#4  0x00007fffda999831 in QXcbIntegration::QXcbIntegration(QStringList const&, int&, char**) ()
   from /nix/store/jimyv15i5qksw6304s45c3ihlpys0xv3-qtbase-5.6.0/lib/qt5/plugins/platforms/../../../libQt5XcbQpa.so.5
#5  0x00007fffdaaf199d in ?? () from /nix/store/jimyv15i5qksw6304s45c3ihlpys0xv3-qtbase-5.6.0/lib/qt5/plugins/platforms/libqxcb.so
#6  0x00007ffff12b54cb in QPlatformIntegrationFactory::create(QString const&, QStringList const&, int&, char**, QString const&) ()
   from /nix/store/xkzpx9xmfjsskc0ddkgakd3567y8i8wa-qtbase-5.6.1/lib/libQt5Gui.so.5
#7  0x00007ffff12c2d73 in QGuiApplicationPrivate::createPlatformIntegration() ()
   from /nix/store/xkzpx9xmfjsskc0ddkgakd3567y8i8wa-qtbase-5.6.1/lib/libQt5Gui.so.5
#8  0x00007ffff12c3b6d in QGuiApplicationPrivate::createEventDispatcher() ()
   from /nix/store/xkzpx9xmfjsskc0ddkgakd3567y8i8wa-qtbase-5.6.1/lib/libQt5Gui.so.5
#9  0x00007ffff0e20006 in QCoreApplicationPrivate::init() ()
   from /nix/store/xkzpx9xmfjsskc0ddkgakd3567y8i8wa-qtbase-5.6.1/lib/libQt5Core.so.5
#10 0x00007ffff12c523b in QGuiApplicationPrivate::init() ()
   from /nix/store/xkzpx9xmfjsskc0ddkgakd3567y8i8wa-qtbase-5.6.1/lib/libQt5Gui.so.5
#11 0x00007ffff18985d9 in QApplicationPrivate::init() ()
   from /nix/store/xkzpx9xmfjsskc0ddkgakd3567y8i8wa-qtbase-5.6.1/lib/libQt5Widgets.so.5
#12 0x0000000000447d0b in main ()

```
### Steps to reproduce

install and run qtox
## Technical details
- System: 16.09pre85242.f145360 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre85242.f145360"

cc @ttuegel   @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16255
