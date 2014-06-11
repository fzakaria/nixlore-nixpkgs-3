From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kde-4.13: Make it kde4_next
Date: Wed, 11 Jun 2014 19:03:14 +0000
Message-ID: <2905.patch.e8973ed9d97f@nixpkgs.nixlore.dev>
In-Reply-To: <2905@nixpkgs.nixlore.dev>
References: <2905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2905/commits/e8973ed9d97f8028c2566cc21e9ab6ede6ba4115
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most things build, but some of the edu and multimedia packages still need work.
---
 .../telepathy/kde/0.8.1.nix                   |  15 +
 .../telepathy/kde/default.nix                 |   9 +-
 .../telepathy/kde/update.sh                   |   4 +-
 pkgs/desktops/kde-4.13/applications/kate.nix  |  11 +
 .../kde-4.13/applications/konsole.nix         |  11 +
 pkgs/desktops/kde-4.13/default.nix            |  44 ++
 .../files/kde-wallpapers-buildsystem.patch    |  17 +
 .../kde-4.13/files/polkit-install.patch       |  12 +
 pkgs/desktops/kde-4.13/kactivities.nix        |   9 +
 pkgs/desktops/kde-4.13/kde-base-artwork.nix   |  14 +
 .../kde-4.13/kde-baseapps/kde-baseapps.nix    |  11 +
 pkgs/desktops/kde-4.13/kde-package/4.13.1.nix | 452 ++++++++++++++++++
 .../desktops/kde-4.13/kde-package/default.nix | 129 +++++
 .../kde-4.13/kde-package/kde-manifest.sh      | 146 ++++++
 .../kde-4.13/kde-package/kde-submodules.xslt  |  22 +
 pkgs/desktops/kde-4.13/kde-runtime.nix        |  24 +
 pkgs/desktops/kde-4.13/kde-wallpapers.nix     |  17 +
 pkgs/desktops/kde-4.13/kde-workspace.nix      |  46 ++
 .../kde-4.13/kdeaccessibility/jovie.nix       |   9 +
 .../kde-4.13/kdeaccessibility/kaccessible.nix |   9 +
 .../kde-4.13/kdeaccessibility/kmag.nix        |  10 +
 .../kde-4.13/kdeaccessibility/kmousetool.nix  |   9 +
 .../kde-4.13/kdeaccessibility/kmouth.nix      |   9 +
 pkgs/desktops/kde-4.13/kdeadmin/kcron.nix     |   9 +
 .../desktops/kde-4.13/kdeadmin/ksystemlog.nix |   9 +
 pkgs/desktops/kde-4.13/kdeadmin/kuser.nix     |   9 +
 .../kde-4.13/kdeartwork/ColorSchemes.nix      |  11 +
 .../kdeartwork/FindXscreensaver.cmake         |  73 +++
 .../kdeartwork/HighResolutionWallpapers.nix   |  11 +
 .../kde-4.13/kdeartwork/IconThemes.nix        |  13 +
 .../kde-4.13/kdeartwork/WeatherWallpapers.nix |  11 +
 .../kde-4.13/kdeartwork/desktopthemes.nix     |  11 +
 .../kde-4.13/kdeartwork/emoticons.nix         |  11 +
 .../kde-4.13/kdeartwork/kscreensaver.nix      |  15 +
 .../kde-4.13/kdeartwork/kwin-styles.nix       |   9 +
 pkgs/desktops/kde-4.13/kdeartwork/styles.nix  |  11 +
 .../kde-4.13/kdeartwork/wallpapers.nix        |  11 +
 pkgs/desktops/kde-4.13/kdebindings/perlqt.nix |  14 +
 pkgs/desktops/kde-4.13/kdebindings/pykde4.nix |  32 ++
 .../kdebindings/qtruby-install-prefix.patch   |  15 +
 pkgs/desktops/kde-4.13/kdebindings/qtruby.nix |  20 +
 .../smokegen-CMakeLists.txt-nix.patch         |  13 +
 .../kde-4.13/kdebindings/smokegen-nix.patch   |  13 +
 .../kde-4.13/kdebindings/smokegen.nix         |  13 +
 .../kde-4.13/kdebindings/smokekde.nix         |  19 +
 .../desktops/kde-4.13/kdebindings/smokeqt.nix |  15 +
 pkgs/desktops/kde-4.13/kdeedu/analitza.nix    |   8 +
 pkgs/desktops/kde-4.13/kdeedu/artikulate.nix  |  11 +
 pkgs/desktops/kde-4.13/kdeedu/blinken.nix     |   8 +
 pkgs/desktops/kde-4.13/kdeedu/cantor.nix      |  13 +
 pkgs/desktops/kde-4.13/kdeedu/kalgebra.nix    |   8 +
 pkgs/desktops/kde-4.13/kdeedu/kalzium.nix     |  13 +
 pkgs/desktops/kde-4.13/kdeedu/kanagram.nix    |   8 +
 pkgs/desktops/kde-4.13/kdeedu/kbruch.nix      |   8 +
 pkgs/desktops/kde-4.13/kdeedu/kgeography.nix  |   8 +
 pkgs/desktops/kde-4.13/kdeedu/khangman.nix    |   8 +
 pkgs/desktops/kde-4.13/kdeedu/kig.nix         |   9 +
 pkgs/desktops/kde-4.13/kdeedu/kiten.nix       |   9 +
 pkgs/desktops/kde-4.13/kdeedu/klettres.nix    |   9 +
 pkgs/desktops/kde-4.13/kdeedu/kmplot.nix      |   9 +
 .../kde-4.13/kdeedu/kqtquickcharts.nix        |   8 +
 pkgs/desktops/kde-4.13/kdeedu/kstars.nix      |  14 +
 pkgs/desktops/kde-4.13/kdeedu/ktouch.nix      |   9 +
 pkgs/desktops/kde-4.13/kdeedu/kturtle.nix     |   9 +
 pkgs/desktops/kde-4.13/kdeedu/kwordquiz.nix   |   9 +
 pkgs/desktops/kde-4.13/kdeedu/libkdeedu.nix   |   8 +
 pkgs/desktops/kde-4.13/kdeedu/marble.nix      |  12 +
 pkgs/desktops/kde-4.13/kdeedu/pairs.nix       |   9 +
 pkgs/desktops/kde-4.13/kdeedu/parley.nix      |   9 +
 pkgs/desktops/kde-4.13/kdeedu/rocs.nix        |  14 +
 pkgs/desktops/kde-4.13/kdeedu/step.nix        |  12 +
 pkgs/desktops/kde-4.13/kdegames/bomber.nix    |   7 +
 pkgs/desktops/kde-4.13/kdegames/bovo.nix      |   8 +
 pkgs/desktops/kde-4.13/kdegames/granatier.nix |   7 +
 pkgs/desktops/kde-4.13/kdegames/kajongg.nix   |  13 +
 pkgs/desktops/kde-4.13/kdegames/kapman.nix    |   7 +
 pkgs/desktops/kde-4.13/kdegames/katomic.nix   |   7 +
 pkgs/desktops/kde-4.13/kdegames/kblackbox.nix |   7 +
 pkgs/desktops/kde-4.13/kdegames/kblocks.nix   |   7 +
 pkgs/desktops/kde-4.13/kdegames/kbounce.nix   |   7 +
 pkgs/desktops/kde-4.13/kdegames/kbreakout.nix |   7 +
 pkgs/desktops/kde-4.13/kdegames/kdiamond.nix  |   7 +
 .../kde-4.13/kdegames/kfourinline.nix         |   7 +
 .../kde-4.13/kdegames/kgoldrunner.nix         |   7 +
 pkgs/desktops/kde-4.13/kdegames/kigo.nix      |   7 +
 pkgs/desktops/kde-4.13/kdegames/killbots.nix  |   7 +
 pkgs/desktops/kde-4.13/kdegames/kiriki.nix    |   7 +
 .../kde-4.13/kdegames/kjumpingcube.nix        |   7 +
 pkgs/desktops/kde-4.13/kdegames/klickety.nix  |   7 +
 pkgs/desktops/kde-4.13/kdegames/klines.nix    |   7 +
 pkgs/desktops/kde-4.13/kdegames/kmahjongg.nix |   7 +
 pkgs/desktops/kde-4.13/kdegames/kmines.nix    |   7 +
 .../kde-4.13/kdegames/knavalbattle.nix        |   7 +
 pkgs/desktops/kde-4.13/kdegames/knetwalk.nix  |   7 +
 pkgs/desktops/kde-4.13/kdegames/kolf.nix      |   7 +
 pkgs/desktops/kde-4.13/kdegames/kollision.nix |   7 +
 pkgs/desktops/kde-4.13/kdegames/konquest.nix  |   7 +
 pkgs/desktops/kde-4.13/kdegames/kpat.nix      |   7 +
 pkgs/desktops/kde-4.13/kdegames/kreversi.nix  |   7 +
 pkgs/desktops/kde-4.13/kdegames/kshisen.nix   |   7 +
 pkgs/desktops/kde-4.13/kdegames/ksirk.nix     |   7 +
 .../desktops/kde-4.13/kdegames/ksnakeduel.nix |   7 +
 .../desktops/kde-4.13/kdegames/kspaceduel.nix |   7 +
 pkgs/desktops/kde-4.13/kdegames/ksquares.nix  |   7 +
 pkgs/desktops/kde-4.13/kdegames/ksudoku.nix   |   7 +
 .../desktops/kde-4.13/kdegames/ktuberling.nix |   7 +
 pkgs/desktops/kde-4.13/kdegames/kubrick.nix   |   7 +
 .../kde-4.13/kdegames/libkdegames.nix         |   7 +
 .../kde-4.13/kdegames/libkmahjongg.nix        |   7 +
 pkgs/desktops/kde-4.13/kdegames/lskat.nix     |   7 +
 pkgs/desktops/kde-4.13/kdegames/palapeli.nix  |  11 +
 pkgs/desktops/kde-4.13/kdegames/picmi.nix     |   7 +
 .../kde-4.13/kdegraphics/gwenview.nix         |  15 +
 pkgs/desktops/kde-4.13/kdegraphics/kamera.nix |  10 +
 .../kde-4.13/kdegraphics/kcolorchooser.nix    |  10 +
 .../kdegraphics/kdegraphics-mobipocket.nix    |  10 +
 .../kdegraphics-strigi-analyzer.nix           |  10 +
 .../kdegraphics/kdegraphics-thumbnailers.nix  |  13 +
 pkgs/desktops/kde-4.13/kdegraphics/kgamma.nix |  10 +
 .../kde-4.13/kdegraphics/kolourpaint.nix      |  10 +
 pkgs/desktops/kde-4.13/kdegraphics/kruler.nix |  10 +
 .../kde-4.13/kdegraphics/ksaneplugin.nix      |  10 +
 .../kde-4.13/kdegraphics/ksnapshot.nix        |  10 +
 .../kde-4.13/kdegraphics/libkdcraw.nix        |  13 +
 .../kde-4.13/kdegraphics/libkexiv2.nix        |  10 +
 .../desktops/kde-4.13/kdegraphics/libkipi.nix |  10 +
 .../kde-4.13/kdegraphics/libksane.nix         |  10 +
 pkgs/desktops/kde-4.13/kdegraphics/okular.nix |  17 +
 .../desktops/kde-4.13/kdegraphics/svgpart.nix |  10 +
 .../kde-4.13/kdelibs/baloo-widgets.nix        |  11 +
 pkgs/desktops/kde-4.13/kdelibs/baloo.nix      |  18 +
 pkgs/desktops/kde-4.13/kdelibs/kdelibs.nix    |  46 ++
 .../kde-4.13/kdelibs/kfilemetadata.nix        |  11 +
 .../kde-4.13/kdemultimedia/audiocd-kio.nix    |   7 +
 .../kde-4.13/kdemultimedia/dragon.nix         |   7 +
 .../kde-4.13/kdemultimedia/ffmpegthumbs.nix   |   7 +
 pkgs/desktops/kde-4.13/kdemultimedia/juk.nix  |  10 +
 pkgs/desktops/kde-4.13/kdemultimedia/kmix.nix |   7 +
 pkgs/desktops/kde-4.13/kdemultimedia/kscd.nix |   7 +
 .../kde-4.13/kdemultimedia/libkcddb.nix       |   8 +
 .../kdemultimedia/libkcompactdisc.nix         |   7 +
 .../kde-4.13/kdemultimedia/mplayerthumbs.nix  |   7 +
 .../kdenetwork/kdenetwork-filesharing.nix     |   9 +
 .../kdenetwork-strigi-analyzers.nix           |   9 +
 pkgs/desktops/kde-4.13/kdenetwork/kget.nix    |  20 +
 pkgs/desktops/kde-4.13/kdenetwork/kopete.nix  |  26 +
 pkgs/desktops/kde-4.13/kdenetwork/kppp.nix    |   9 +
 pkgs/desktops/kde-4.13/kdenetwork/krdc.nix    |   9 +
 pkgs/desktops/kde-4.13/kdenetwork/krfb.nix    |   9 +
 .../kde-4.13/kdenetwork/zeroconf-ioslave.nix  |   9 +
 pkgs/desktops/kde-4.13/kdepim-runtime.nix     |  16 +
 pkgs/desktops/kde-4.13/kdepim.nix             |  28 ++
 pkgs/desktops/kde-4.13/kdepimlibs.nix         |  19 +
 pkgs/desktops/kde-4.13/kdeplasma-addons.nix   |  23 +
 pkgs/desktops/kde-4.13/kdesdk/cervisia.nix    |   9 +
 .../kde-4.13/kdesdk/dolphin-plugins.nix       |  11 +
 .../desktops/kde-4.13/kdesdk/kapptemplate.nix |   9 +
 pkgs/desktops/kde-4.13/kdesdk/kcachegrind.nix |   9 +
 .../kde-4.13/kdesdk/kde-dev-scripts.nix       |   9 +
 .../kde-4.13/kdesdk/kde-dev-utils.nix         |  11 +
 .../kde-4.13/kdesdk/kdesdk-kioslaves.nix      |  12 +
 .../kdesdk/kdesdk-strigi-analyzers.nix        |   9 +
 .../kde-4.13/kdesdk/kdesdk-thumbnailers.nix   |  10 +
 pkgs/desktops/kde-4.13/kdesdk/kompare.nix     |   9 +
 .../kde-4.13/kdesdk/libkomparediff2.nix       |   9 +
 pkgs/desktops/kde-4.13/kdesdk/lokalize.nix    |  13 +
 pkgs/desktops/kde-4.13/kdesdk/okteta.nix      |  13 +
 pkgs/desktops/kde-4.13/kdesdk/poxml.nix       |   9 +
 pkgs/desktops/kde-4.13/kdesdk/umbrello.nix    |   9 +
 pkgs/desktops/kde-4.13/kdetoys/amor.nix       |   9 +
 pkgs/desktops/kde-4.13/kdetoys/kteatime.nix   |   9 +
 pkgs/desktops/kde-4.13/kdetoys/ktux.nix       |   9 +
 pkgs/desktops/kde-4.13/kdeutils/ark.nix       |  17 +
 pkgs/desktops/kde-4.13/kdeutils/filelight.nix |   9 +
 pkgs/desktops/kde-4.13/kdeutils/kcalc.nix     |   9 +
 .../kde-4.13/kdeutils/kcharselect.nix         |   9 +
 pkgs/desktops/kde-4.13/kdeutils/kdf.nix       |   9 +
 pkgs/desktops/kde-4.13/kdeutils/kfloppy.nix   |   9 +
 pkgs/desktops/kde-4.13/kdeutils/kgpg.nix      |  10 +
 .../kde-4.13/kdeutils/kremotecontrol.nix      |   9 +
 pkgs/desktops/kde-4.13/kdeutils/ktimer.nix    |   9 +
 .../kde-4.13/kdeutils/kwalletmanager.nix      |   9 +
 .../kde-4.13/kdeutils/print-manager.nix       |  27 ++
 .../kde-4.13/kdeutils/superkaramba.nix        |  11 +
 pkgs/desktops/kde-4.13/kdeutils/sweeper.nix   |   9 +
 .../kde-4.13/kdewebdev/kfilereplace.nix       |  10 +
 .../kde-4.13/kdewebdev/kimagemapeditor.nix    |  10 +
 .../kde-4.13/kdewebdev/klinkstatus.nix        |  13 +
 .../desktops/kde-4.13/kdewebdev/kommander.nix |   9 +
 pkgs/desktops/kde-4.13/l10n/default.nix       |  46 ++
 pkgs/desktops/kde-4.13/l10n/l10n-manifest.sh  |  32 ++
 .../kde-4.13/l10n/manifest-4.13.1.nix         | 267 +++++++++++
 pkgs/desktops/kde-4.13/oxygen-icons.nix       |  15 +
 .../kde-4.13/support/akonadi/default.nix      |  24 +
 pkgs/development/libraries/farstream/0.1.nix  |  26 +
 pkgs/top-level/all-packages.nix               |  17 +-
 196 files changed, 3259 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/telepathy/kde/0.8.1.nix
 create mode 100644 pkgs/desktops/kde-4.13/applications/kate.nix
 create mode 100644 pkgs/desktops/kde-4.13/applications/konsole.nix
 create mode 100644 pkgs/desktops/kde-4.13/default.nix
 create mode 100644 pkgs/desktops/kde-4.13/files/kde-wallpapers-buildsystem.patch
 create mode 100644 pkgs/desktops/kde-4.13/files/polkit-install.patch
 create mode 100644 pkgs/desktops/kde-4.13/kactivities.nix
 create mode 100644 pkgs/desktops/kde-4.13/kde-base-artwork.nix
 create mode 100644 pkgs/desktops/kde-4.13/kde-baseapps/kde-baseapps.nix
 create mode 100644 pkgs/desktops/kde-4.13/kde-package/4.13.1.nix
 create mode 100644 pkgs/desktops/kde-4.13/kde-package/default.nix
 create mode 100755 pkgs/desktops/kde-4.13/kde-package/kde-manifest.sh
 create mode 100644 pkgs/desktops/kde-4.13/kde-package/kde-submodules.xslt
 create mode 100644 pkgs/desktops/kde-4.13/kde-runtime.nix
 create mode 100644 pkgs/desktops/kde-4.13/kde-wallpapers.nix
 create mode 100644 pkgs/desktops/kde-4.13/kde-workspace.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeaccessibility/jovie.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeaccessibility/kaccessible.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeaccessibility/kmag.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeaccessibility/kmousetool.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeaccessibility/kmouth.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeadmin/kcron.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeadmin/ksystemlog.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeadmin/kuser.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeartwork/ColorSchemes.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeartwork/FindXscreensaver.cmake
 create mode 100644 pkgs/desktops/kde-4.13/kdeartwork/HighResolutionWallpapers.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeartwork/IconThemes.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeartwork/WeatherWallpapers.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeartwork/desktopthemes.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeartwork/emoticons.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeartwork/kscreensaver.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeartwork/kwin-styles.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeartwork/styles.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeartwork/wallpapers.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdebindings/perlqt.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdebindings/pykde4.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdebindings/qtruby-install-prefix.patch
 create mode 100644 pkgs/desktops/kde-4.13/kdebindings/qtruby.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdebindings/smokegen-CMakeLists.txt-nix.patch
 create mode 100644 pkgs/desktops/kde-4.13/kdebindings/smokegen-nix.patch
 create mode 100644 pkgs/desktops/kde-4.13/kdebindings/smokegen.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdebindings/smokekde.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdebindings/smokeqt.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/analitza.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/artikulate.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/blinken.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/cantor.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/kalgebra.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/kalzium.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/kanagram.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/kbruch.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/kgeography.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/khangman.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/kig.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/kiten.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/klettres.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/kmplot.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/kqtquickcharts.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/kstars.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/ktouch.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/kturtle.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/kwordquiz.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/libkdeedu.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/marble.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/pairs.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/parley.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/rocs.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeedu/step.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/bomber.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/bovo.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/granatier.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/kajongg.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/kapman.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/katomic.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/kblackbox.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/kblocks.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/kbounce.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/kbreakout.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/kdiamond.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/kfourinline.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/kgoldrunner.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/kigo.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/killbots.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/kiriki.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/kjumpingcube.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/klickety.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/klines.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/kmahjongg.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/kmines.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/knavalbattle.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/knetwalk.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/kolf.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/kollision.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/konquest.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/kpat.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/kreversi.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/kshisen.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/ksirk.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/ksnakeduel.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/kspaceduel.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/ksquares.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/ksudoku.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/ktuberling.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/kubrick.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/libkdegames.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/libkmahjongg.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/lskat.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/palapeli.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegames/picmi.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegraphics/gwenview.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegraphics/kamera.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegraphics/kcolorchooser.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegraphics/kdegraphics-mobipocket.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegraphics/kdegraphics-strigi-analyzer.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegraphics/kdegraphics-thumbnailers.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegraphics/kgamma.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegraphics/kolourpaint.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegraphics/kruler.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegraphics/ksaneplugin.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegraphics/ksnapshot.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegraphics/libkdcraw.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegraphics/libkexiv2.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegraphics/libkipi.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegraphics/libksane.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegraphics/okular.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdegraphics/svgpart.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdelibs/baloo-widgets.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdelibs/baloo.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdelibs/kdelibs.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdelibs/kfilemetadata.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdemultimedia/audiocd-kio.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdemultimedia/dragon.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdemultimedia/ffmpegthumbs.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdemultimedia/juk.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdemultimedia/kmix.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdemultimedia/kscd.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdemultimedia/libkcddb.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdemultimedia/libkcompactdisc.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdemultimedia/mplayerthumbs.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdenetwork/kdenetwork-filesharing.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdenetwork/kdenetwork-strigi-analyzers.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdenetwork/kget.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdenetwork/kopete.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdenetwork/kppp.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdenetwork/krdc.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdenetwork/krfb.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdenetwork/zeroconf-ioslave.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdepim-runtime.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdepim.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdepimlibs.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeplasma-addons.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdesdk/cervisia.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdesdk/dolphin-plugins.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdesdk/kapptemplate.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdesdk/kcachegrind.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdesdk/kde-dev-scripts.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdesdk/kde-dev-utils.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdesdk/kdesdk-kioslaves.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdesdk/kdesdk-strigi-analyzers.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdesdk/kdesdk-thumbnailers.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdesdk/kompare.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdesdk/libkomparediff2.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdesdk/lokalize.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdesdk/okteta.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdesdk/poxml.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdesdk/umbrello.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdetoys/amor.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdetoys/kteatime.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdetoys/ktux.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeutils/ark.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeutils/filelight.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeutils/kcalc.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeutils/kcharselect.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeutils/kdf.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeutils/kfloppy.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeutils/kgpg.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeutils/kremotecontrol.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeutils/ktimer.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeutils/kwalletmanager.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeutils/print-manager.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeutils/superkaramba.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdeutils/sweeper.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdewebdev/kfilereplace.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdewebdev/kimagemapeditor.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdewebdev/klinkstatus.nix
 create mode 100644 pkgs/desktops/kde-4.13/kdewebdev/kommander.nix
 create mode 100644 pkgs/desktops/kde-4.13/l10n/default.nix
 create mode 100755 pkgs/desktops/kde-4.13/l10n/l10n-manifest.sh
 create mode 100644 pkgs/desktops/kde-4.13/l10n/manifest-4.13.1.nix
 create mode 100644 pkgs/desktops/kde-4.13/oxygen-icons.nix
 create mode 100644 pkgs/desktops/kde-4.13/support/akonadi/default.nix
 create mode 100644 pkgs/development/libraries/farstream/0.1.nix

diff --git a/pkgs/applications/networking/instant-messengers/telepathy/kde/0.8.1.nix b/pkgs/applications/networking/instant-messengers/telepathy/kde/0.8.1.nix
new file mode 100644
index 000000000000..d7fd28fca2e8
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/telepathy/kde/0.8.1.nix
@@ -0,0 +1,15 @@
+[
+{name="ktp-accounts-kcm";key="accounts_kcm";sha256="0zz6gwv0ikb6kbx975bibbjiy20hd4xlkshrbq7xrjxhryr75kki";}
+{name="ktp-approver";key="approver";sha256="0ljrs3yz4jsi9dm3d2a4chbvj98bqmia6khzx1bjd5v04hlix0i8";}
+{name="ktp-auth-handler";key="auth_handler";sha256="14lv1nk98nz00pcklmigiqyb2p2gfvc3nrnb3xwf6c1lla4fjsil";}
+{name="ktp-call-ui";key="call_ui";sha256="02dcac0kw4j5vf82m67h6zjhdvcbcz3hcw4wi3v4ghgq3xiyf3pa";}
+{name="ktp-common-internals";key="common_internals";sha256="16h9d8yjjf1yh8n9d89b2fqmr7xvmg3wqrfr194fc1cmsvqaq6ba";}
+{name="ktp-contact-list";key="contact_list";sha256="09cfc7zg9wx8nyi7gczq0z9k43k60dqx70i1xc8944npr5da4fsm";}
+{name="ktp-contact-runner";key="contact_runner";sha256="04m0zfff6535r62a1hczywizv2p9barh7br81a1ghqr5hp17g842";}
+{name="ktp-desktop-applets";key="desktop_applets";sha256="1k7qqkf73lbqhsplvlybcprw7mwiyjqhhw29rgc4ds61mnj5qsqw";}
+{name="ktp-filetransfer-handler";key="filetransfer_handler";sha256="06sk56dpzi3jk1xsdqv66bkd1s1xvd9ivpsg8ffijp7l7jxg8745";}
+{name="ktp-kded-integration-module";key="kded_integration_module";sha256="1vmvfcxd3mbhlwacy23p735ih8ry1iil03bii8g74lnfzx6qssf4";}
+{name="ktp-send-file";key="send_file";sha256="1gqrypw75728jxx3cf29ps63mpxl9p4paa2faj4374j3fphfax68";}
+{name="ktp-text-ui";key="text_ui";sha256="1hn6lw3k8wzpzv5g0h1cmpkjvl11cxwpkgpcxdaz5dpbzgaa1ldg";}
+{name="telepathy-logger-qt";key="telepathy_logger_qt";sha256="17bfkbxc7gfcspmjd5w6vn9a75f36qinj7illqafb7k0jqqz2nq6";}
+]
diff --git a/pkgs/applications/networking/instant-messengers/telepathy/kde/default.nix b/pkgs/applications/networking/instant-messengers/telepathy/kde/default.nix
index d41db2e44983..335519acecd2 100644
--- a/pkgs/applications/networking/instant-messengers/telepathy/kde/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telepathy/kde/default.nix
@@ -1,9 +1,10 @@
 { stdenv, fetchurl, fetchgit, telepathy_qt, kdelibs, kde_workspace, gettext, dbus_libs
-, pkgconfigUpstream , qt_gstreamer, telepathy_glib, telepathy_logger, qjson, flex, bison }:
+, pkgconfigUpstream , qt_gstreamer, telepathy_glib, telepathy_logger, qjson, flex, bison
+, farstream }:
 
 let
   pkgconfig = pkgconfigUpstream;
-  version = "0.5.3";
+  version = "0.8.1";
   manifest = import (./. + "/${version}.nix");
 
   overrides = {
@@ -14,7 +15,7 @@ let
 
   extraBuildInputs = {
     auth_handler = [ qjson ];
-    call_ui = [ qt_gstreamer telepathy_glib ];
+    call_ui = [ qt_gstreamer telepathy_glib farstream ];
     contact_applet = [ kde_workspace ];
     telepathy_logger_qt = [ telepathy_logger qt_gstreamer ];
     text_ui = [ ktp.telepathy_logger_qt qt_gstreamer telepathy_logger ];
@@ -33,7 +34,7 @@ let
         name = "${name}-${version}";
 
         src = fetchurl {
-          url = "mirror://kde/unstable/kde-telepathy/${version}/src/${name}-${version}.tar.bz2";
+          url = "mirror://kde/stable/kde-telepathy/${version}/src/${name}-${version}.tar.bz2";
           inherit sha256;
         };
 
diff --git a/pkgs/applications/networking/instant-messengers/telepathy/kde/update.sh b/pkgs/applications/networking/instant-messengers/telepathy/kde/update.sh
index 199607047b80..25ceef1e002c 100755
--- a/pkgs/applications/networking/instant-messengers/telepathy/kde/update.sh
+++ b/pkgs/applications/networking/instant-messengers/telepathy/kde/update.sh
@@ -5,7 +5,7 @@ usage() {
 }
 
 download() {
-  URL=ftp://ftp.kde.org/pub/kde/unstable/kde-telepathy/$1/src
+  URL=ftp://ftp.kde.org/pub/kde/stable/kde-telepathy/$1/src
   destdir=$2
   if test -n "$KDE_FULL_SESSION"; then
     kioclient copy $URL $destdir
@@ -35,4 +35,4 @@ for name in $packages; do
   key=${name#ktp-}
   echo "{name=\"${name}\";key=\"${key//-/_}\";sha256=\"${hash}\";}"
 done
-echo "]"
\ No newline at end of file
+echo "]"
diff --git a/pkgs/desktops/kde-4.13/applications/kate.nix b/pkgs/desktops/kde-4.13/applications/kate.nix
new file mode 100644
index 000000000000..63bfa12c4bb4
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/applications/kate.nix
@@ -0,0 +1,11 @@
+{ kde, kdelibs, kactivities, qjson, pyqt4, sip, python, pykde4}:
+
+kde {
+
+  buildInputs = [ kdelibs kactivities qjson pyqt4 sip python pykde4 ];
+
+  meta = {
+    description = "Kate, the KDE Advanced Text Editor, as well as KWrite";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/applications/konsole.nix b/pkgs/desktops/kde-4.13/applications/konsole.nix
new file mode 100644
index 000000000000..0db47fb2d7c4
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/applications/konsole.nix
@@ -0,0 +1,11 @@
+{ kde, kdelibs, kde_baseapps }:
+
+kde {
+
+  buildInputs = [ kdelibs kde_baseapps ];
+
+  meta = {
+    description = "Konsole, the KDE terminal emulator";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/default.nix b/pkgs/desktops/kde-4.13/default.nix
new file mode 100644
index 000000000000..1dca60c0f28e
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/default.nix
@@ -0,0 +1,44 @@
+{ callPackage, callPackageOrig, stdenv, qt48, release ? "4.13.1" }:
+
+let
+  branch = "4.13";
+
+  # Need callPackageOrig to avoid infinite cycle
+  kde = callPackageOrig ./kde-package {
+    inherit release branch ignoreList extraSubpkgs callPackage;
+  };
+
+  # The list of igored individual modules
+  ignoreList = {
+    # Doesn't work yet
+    kdeutils = [ "ksecrets" ];
+    # kdeadmin/strigi-analyzer has no real code
+    kdeadmin = [ "strigi-analyzer" ];
+    # Most of kdebindings do not compile due to a bug in the buildsystem
+    kdebindings = [ "kimono" "korundum" "kross-interpreters" "perlkde" "qyoto" ];
+  };
+
+  # Extra subpackages in the manifest format
+  extraSubpkgs = {};
+
+in
+
+kde.modules // kde.individual //
+{
+  inherit (kde) manifest modules individual splittedModuleList;
+
+  akonadi = callPackage ./support/akonadi { };
+
+  qt4 = qt48;
+
+  kdebase_workspace = kde.modules.kde_workspace;
+
+  inherit release;
+
+  full = stdenv.lib.attrValues kde.modules;
+
+  l10n = callPackage ./l10n {
+    inherit release branch;
+    inherit (kde.manifest) stable;
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/files/kde-wallpapers-buildsystem.patch b/pkgs/desktops/kde-4.13/files/kde-wallpapers-buildsystem.patch
new file mode 100644
index 000000000000..378cdb646940
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/files/kde-wallpapers-buildsystem.patch
@@ -0,0 +1,17 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 3d3e247..f78db67 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,5 +1,10 @@
+-find_package(KDE4 REQUIRED)
+-include(KDE4Defaults)
++project(kde-wallpapers NONE)
++if( WALLPAPER_INSTALL_DIR )
++  message(STATUS "Installing wallpapers to user-supplied directory ${WALLPAPER_INSTALL_DIR}")
++else()
++  find_package(KDE4 REQUIRED)
++  include(KDE4Defaults)
++endif()
+ 
+ install(DIRECTORY Air DESTINATION ${WALLPAPER_INSTALL_DIR} PATTERN .svn EXCLUDE)
+ 
diff --git a/pkgs/desktops/kde-4.13/files/polkit-install.patch b/pkgs/desktops/kde-4.13/files/polkit-install.patch
new file mode 100644
index 000000000000..d2ecac663ec5
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/files/polkit-install.patch
@@ -0,0 +1,12 @@
+diff -ru -x '*~' kdelibs-4.6.90-orig/kdecore/auth/ConfigureChecks.cmake kdelibs-4.6.90/kdecore/auth/ConfigureChecks.cmake
+--- kdelibs-4.6.90-orig/kdecore/auth/ConfigureChecks.cmake	2011-05-20 22:24:54.000000000 +0200
++++ kdelibs-4.6.90/kdecore/auth/ConfigureChecks.cmake	2011-07-12 14:03:00.000000000 +0200
+@@ -139,7 +139,7 @@
+         ${CMAKE_INSTALL_PREFIX} _KDE4_AUTH_POLICY_FILES_INSTALL_DIR
+         ${POLKITQT-1_POLICY_FILES_INSTALL_DIR})
+ 
+-    set(KDE4_AUTH_POLICY_FILES_INSTALL_DIR ${_KDE4_AUTH_POLICY_FILES_INSTALL_DIR} CACHE STRING 
++    set(KDE4_AUTH_POLICY_FILES_INSTALL_DIR "\${CMAKE_INSTALL_PREFIX}/share/polkit-1/actions" CACHE STRING 
+         "Where policy files generated by KAuth will be installed" FORCE)
+ elseif(KDE4_AUTH_BACKEND_NAME STREQUAL "FAKE")
+     set (KAUTH_COMPILING_FAKE_BACKEND TRUE)
diff --git a/pkgs/desktops/kde-4.13/kactivities.nix b/pkgs/desktops/kde-4.13/kactivities.nix
new file mode 100644
index 000000000000..756e93edffc8
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kactivities.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs, baloo }:
+
+kde {
+  propagatedBuildInputs = [ kdelibs baloo ];
+
+  meta = {
+    description = "KDE activities library and daemon";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kde-base-artwork.nix b/pkgs/desktops/kde-4.13/kde-base-artwork.nix
new file mode 100644
index 000000000000..3f416cebddc4
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kde-base-artwork.nix
@@ -0,0 +1,14 @@
+{ kde, kdelibs }:
+
+kde {
+  outputHashAlgo = "sha256";
+  outputHashMode = "recursive";
+  outputHash = "0mrd3w7rhsj0v92c8rh9zjxyifq7wyvwszksf2gyn53dzd06blk8";
+
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "KDE Base artwork";
+    license = "GPL";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kde-baseapps/kde-baseapps.nix b/pkgs/desktops/kde-4.13/kde-baseapps/kde-baseapps.nix
new file mode 100644
index 000000000000..1af5c0fc69db
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kde-baseapps/kde-baseapps.nix
@@ -0,0 +1,11 @@
+{ kde, kdelibs, htmlTidy, kactivities
+, baloo, baloo_widgets, libXt }:
+
+kde {
+  buildInputs = [ kdelibs baloo baloo_widgets htmlTidy kactivities libXt ];
+
+  meta = {
+    description = "Base KDE applications, including the Dolphin file manager and Konqueror web browser";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kde-package/4.13.1.nix b/pkgs/desktops/kde-4.13/kde-package/4.13.1.nix
new file mode 100644
index 000000000000..36bff60dedb8
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kde-package/4.13.1.nix
@@ -0,0 +1,452 @@
+{stable=true;
+hashes=builtins.listToAttrs[
+  {name="amor";value="0y68czkqzk8dbbxwr6b1ydadb9cjw1c2ksjq02h31bvwpjrd5kgv";}
+  {name="analitza";value="0ln5hb1wxidkis9vp5lf2m4zsn35b14yh0ixwskgjgafg9kyj2i9";}
+  {name="ark";value="0pg4g0mr51hxgip07vgng9c3a0cdmis1fzng00w7bsd2wwf709y9";}
+  {name="artikulate";value="17ilbshd2m04dynx5dlxjnvalkwxn4h6h34hy0mr41l72xdrr7nv";}
+  {name="audiocd-kio";value="0yilwb6612hpbdah2zxqzb7si4k6gmjiw6a9irmkdf431kb6y5zh";}
+  {name="baloo";value="1ms6zvk9j5ir2zn0i7mfsc7mwp80dvzaip109pxkblzdp7i14lcz";}
+  {name="baloo-widgets";value="0linmxaqfhczyha8arnsdh75wy9wny7j71sddiy094ggn29m7v5i";}
+  {name="blinken";value="0iw03wddxgnxhvqj5rqlxj5v4mm0rz2m32i589h8abc6aff65ax4";}
+  {name="bomber";value="0vkmrcaka7m6c9lja8rxy81kjx7599gg3fz9lzaqrwm7ald22sjh";}
+  {name="bovo";value="097srj28f2vm26nf5ga4nl3np5427l8ja4j0cyqx5ibdaq2yr72m";}
+  {name="cantor";value="0a5pdinlkw6vmwg322cb39qw43wvfrrhbbirm5yd2f5cha494yr2";}
+  {name="cervisia";value="1wji0vfd85i15nmdqkz05hs3jsca3yx20x2xab5r3jixmp0fb07h";}
+  {name="dolphin-plugins";value="1aaay59biqyjgqizrcgyix1mvdb2dmjdj6m77g2kmms5k58whcy0";}
+  {name="dragon";value="09qpgliv7y7pfkv6d8401ijj3mqhhklpmcvx2r5snvhk66lb7l37";}
+  {name="ffmpegthumbs";value="1c2wrb0jf13jmp328bvdn25v8jpf8vj2gq6j3xv85z8f5x6yyaa9";}
+  {name="filelight";value="0av79pfsllfi0lixyac7ww1x800cnsg5axdd2qkyimza6nzv2mly";}
+  {name="granatier";value="0z04k32bm7pgnj42vnmzzix8c6qnkbynzlbzi33jbiipcbvxfqb3";}
+  {name="gwenview";value="1k925ggz5pi4bjycv5jza4gmyla3cj9c48aj6pz9fci11qfvzih3";}
+  {name="jovie";value="1w93rw2w8r3chn2y77h72dsksm3wfr982hhrqk0bc6n8f1jrydp9";}
+  {name="juk";value="1przsv0awz50jnm1nw4njv1m6i1r9xkniqcvii4r5iaxkpbzi98p";}
+  {name="kaccessible";value="1fzz7qzkam7ynw8n1bkna05l0l74v94rkflfi2k0nb8jnffz2pvw";}
+  {name="kactivities";value="071kln1lfk3nl6blkvacmryh6sf12wag73cxcmrgak3z460j4bv9";}
+  {name="kajongg";value="1d9nbj0w681zbsrcwfrd429gpcjwlifhmf7r8s2md2yghwdmrjnj";}
+  {name="kalgebra";value="1ajbyq75612ay9di1mrzcw9sqyz2kiiycbpsmb08r833sw8wl6n0";}
+  {name="kalzium";value="10i29xpvxpy451n7wc0pbz9fb58cvk5cc4lw102jnbs9cidf91rs";}
+  {name="kamera";value="1mychaqpngqvnskhrvcgxyh35nws5jlyid2v7dhfw7b3igp3lk36";}
+  {name="kanagram";value="1mfb0pf690k34nyyxnb6cb1gz0h82k7lprgsxim8l4j8k33q0zws";}
+  {name="kapman";value="0jmz9bgz0jp5xm2cmqjh8bnkn7sslf59hjmqip8jqkv965nsibvw";}
+  {name="kapptemplate";value="0qiypln1n9lli492ky24p85p1qncijgc8q89k4wgv95iz517rnf8";}
+  {name="kate";value="0w9hgzdv6l0rwcrfay11vmlcz8vnci944ns1p25rpc8lggk0ikz2";}
+  {name="katomic";value="1dyi9gxfy9hjq7jjsmsj4icy7sf249jhgl83zw0gpcx1g3m14km8";}
+  {name="kblackbox";value="102iiq2whc52lkp49p6kpzcdywwkq8dxikgdrr1vgzx2wrvyr84d";}
+  {name="kblocks";value="1zzkqinhh5c6x429rsiw6df71da9c1ifi12bsn2wpspczqb30gxs";}
+  {name="kbounce";value="1i2fqkh034a298jmvvpbpvpaqc3x0lk3dsb4wfw6h2k2wn2z7d0m";}
+  {name="kbreakout";value="17fhh51lnglnyhicalwvyk9sgqipv4dsg499i4manl92k8vaiphj";}
+  {name="kbruch";value="0nmya5j9biaz414pjipnjs2n7qbqfhcbsj5lwcmwijnyh1fywrgb";}
+  {name="kcachegrind";value="1fms873zs2q63a6w30gfvnshx5s0b65qpl9ravz9j7dqf1ahqlcj";}
+  {name="kcalc";value="1laxa8wlxxiij2g7fllg76hz77srawm6mq21pjshzan3x5pq628f";}
+  {name="kcharselect";value="1h588vh64pxrg31vyrp3awksm73panf1wlbmf6mg1yglrv6f850g";}
+  {name="kcolorchooser";value="1hpc9j001rmzs67gnd1qqadqd9p0jg55fwyj6fhk8jww2mb9hmsd";}
+  {name="kcron";value="0dw8i2b1wwpa3zlawyvv3xqm2vdyqjhsi975bdlscz2dcpxyi3cv";}
+  {name="kdeartwork";value="04rbwxp7n847i6f5x8gqr4x3drc9cn9kcpqb818ndalx516ab95i";}
+  {name="kde-baseapps";value="1ddwjy7srb7ldsn5gxvb04r15wnqwxbd0qrx0036ckvvbh5s8z7v";}
+  {name="kde-base-artwork";value="053icizrvqcl1vp15ggjqns2qdzrky7rngwzmg6cdc98lrj117x1";}
+  {name="kde-dev-scripts";value="1wwwddjsmkdxlq0h84s4895siww2m2ikfic5hn6vd1g746nnl2p7";}
+  {name="kde-dev-utils";value="17ilqcmzxf2jvwkkldspkdkvnsy7h41405vy5i87hdd4mimdq5sz";}
+  {name="kdegraphics-mobipocket";value="01iyp3bl2m06ijsw3gvai4b8vll777pr7bkx01qsgzykzvjb9582";}
+  {name="kdegraphics-strigi-analyzer";value="1ijzpfndfanjainic2p0c99xl05bflrq7rzx1p7d3ad7mf1c29gl";}
+  {name="kdegraphics-thumbnailers";value="1xd0wicq9pf0db9w2g73783gsazbxdy1v54mbxn2yj1xjv87cslp";}
+  {name="kdelibs";value="19166c43fm799qazjy7ij1r7fdzb9pcawfcvdz05rynsrbna72q8";}
+  {name="kdenetwork-filesharing";value="0zwf1vza67jkk2pgj8mv4x13dsajcqjnycikq1v5fysd20gzf4ay";}
+  {name="kdenetwork-strigi-analyzers";value="00f43dg458sf59laxrkdmkrv9rxy1ixghhddr9fq9a9lqgyblmaj";}
+  {name="kdepim";value="13bb3zyky3h32y5vqca39nz58ys9l6a5cxlqzzwa7bclikxf09dw";}
+  {name="kdepimlibs";value="0bm0anpl5m034zvj8k2199gfvvdkwksj41ln841xr4xzidpqxqd9";}
+  {name="kdepim-runtime";value="13wscp2na7h10m3sj8smpcdyiz2x25l5qjb5p2384pw7wwhann7v";}
+  {name="kdeplasma-addons";value="1bjrgw4z3gii14b9vh1fsihpvp9x0c30b2srnngn4yg8ph96hkcc";}
+  {name="kde-runtime";value="0l9ympj1yd5d1n51df64fzvd2q8y1v2qr57d2xjprm79jps3nnmy";}
+  {name="kdesdk-kioslaves";value="08k6f4f9gc0v9hbdkd8wz224gawkk989lwzysx29ry29fwzgrg9g";}
+  {name="kdesdk-strigi-analyzers";value="04j37xfh195iwl93p4ssk6hmp2q2bw6xkxjnlfghi6j94gczfa4b";}
+  {name="kdesdk-thumbnailers";value="1zvzarcjprd2cff1mgliww8m4kj0h7grfqh8r5rkf3c8zg8qy5nq";}
+  {name="kde-wallpapers";value="0m3dfmkvmxdiiy762fz0na8vb57avnp2v9qqv1l221iawsm5kjbl";}
+  {name="kdewebdev";value="1b1y0f5yc67bnr6navjh2jglim5r42cxb34hmlvf3m5738djb9f2";}
+  {name="kdf";value="0fdk7kljpdlvvy8n9kl3cqk81jmcl8pygfjs5hsscy8cia32ifg0";}
+  {name="kdiamond";value="1h5lz93sz3hil5w6c3nkb17qwvvy0828yrbyffz0g4p64jx7xig8";}
+  {name="kfilemetadata";value="03jpwayayzclhmg6fbgrl5pybxn1fv82h23b4iwfidqyar2pcp1n";}
+  {name="kfloppy";value="0irrb47d9s6aw216ms3ig0rxbidn2g1l1hm78h2h57cd4ygwmbfq";}
+  {name="kfourinline";value="1wqprc2rxm2a2x97vxzl9p57x6bhszdc1il5grp2ifh9sp6qqd3y";}
+  {name="kgamma";value="0adnzjxx6l11xrdpkhgdzv25q4wxkx4pfq34x52rgccf5ga0dhvq";}
+  {name="kgeography";value="0d3q8czmq6nxmb87fq29g3hqydh73il2gjx8f9qhm275vkfsr06n";}
+  {name="kget";value="1ya6ddjnns876c8iylmpd6f3jwgppvlb8hl91gyd264jvrb5z1al";}
+  {name="kgoldrunner";value="1cfyhl1iw6hfxrz6j63fgpf7452q8mqq0chp0ay5vzyymdv917wa";}
+  {name="kgpg";value="1r2jbi4ywjp8d2kdpyaj0nhp97l1b0s7qnffh49yyl4sifb77y28";}
+  {name="khangman";value="00rpjv7gagigwgvx2llykpdxp2pb1q7w10h0d42zpikjw04ac55q";}
+  {name="kig";value="02fzw6flx7fc7jmlyx4vvhrr6wzg428aa8hbwx11b8gqfy79vblh";}
+  {name="kigo";value="1brqg38sxxgzcfmz2r0wxh33673x9rywjiv1i1zzzlc1p2gl9pxn";}
+  {name="killbots";value="0x60xqgkab6q1x1cnyknpaxrv4p13xm2hb01m10989hvqzhc1nvw";}
+  {name="kimono";value="05cd0yp71hay3f3wqk49yxk3b5wp6jh0vnna2sih3n7rd8q01rs8";}
+  {name="kiriki";value="1r529q3qlni3wmvphj2a2ygnhls0jwj3bjl51an7h46qb8gbhh3g";}
+  {name="kiten";value="1d6bx1551iqdwbhw195w2l40nbm70jx711f4nm5qyq1lysqc25hi";}
+  {name="kjumpingcube";value="0g1z81a0s1hkqpr842bi77pmgd9pr5xsg3sznmg4c03iryx3xvmf";}
+  {name="klettres";value="0jlv0w1xmhj97sga79f27pvyax1gdzsk38i87i4ngfr7bnkzs54l";}
+  {name="klickety";value="0n5cnas914afp6kzyzfdv3314i7clxnydk8g0xksxn5mdmc0337b";}
+  {name="klines";value="1cafff7n2avz9mkb4vy1s5b8sp2hwkklg2aby1xbaf09k8y6zj9n";}
+  {name="kmag";value="0pb9f2v7zdvvs7v9nhdczqhx0vzp8vxlx4va6xpamsal1xncninj";}
+  {name="kmahjongg";value="126dayjk3fza4slan40jljrmfh1a4ym6whnx9g02bmkwfssa0fb3";}
+  {name="kmines";value="08xaivpi6zxhjmwvxxg2hz4ccss2n7a6w75q52773d6l8mym3nzh";}
+  {name="kmix";value="0mnyxicdnwp2gpfgbsch6m9vq1xv4j3r2s2w5pkl7xz6ccmvdghb";}
+  {name="kmousetool";value="09rvxipmzjmlbfr9ay38r8d5myqvmzd7z9ampwjffwp3x7p6q4dd";}
+  {name="kmouth";value="02gy8fbbj8zyk7lbk4dc4d21mss9xysqz5kr38yypgvhcf7kh5ny";}
+  {name="kmplot";value="018m7zvpg0hrzdh4c1s79w1x9jpaznplcffrir0dznmm2qj7vccg";}
+  {name="knavalbattle";value="0ajxmf5w5cm928a2588cf55xqjyw1xc18p4ahdjjq9nm3gvzx2pn";}
+  {name="knetwalk";value="0w71z5if3vc1f752nd4ysm2r2j86r95nynd85p006kk79ary6650";}
+  {name="kolf";value="0lm6g233v52qjfxfn2dpc2w987spixk6dsb4ybccjfsmpckkrr3c";}
+  {name="kollision";value="1vpjs7d7y2nzza2dnccblh3dx9hjc1affmwbfgi27sl05rjzhqrv";}
+  {name="kolourpaint";value="07fydn9fhl267ls4xh5j928fhacjmbgx1ivryglvbvxsr2d33rjq";}
+  {name="kompare";value="0zpm9yhm18w6vbw2kzkv63rkx3bpzpazswh7lgwhi5z14mnxbws0";}
+  {name="konquest";value="04bwps7canjvmzh30dgay5ng7m1xslkm9wh94p5x77hgqk9qj830";}
+  {name="konsole";value="06wbwjfjnq3rlgbz188zjz4fqxqrqiqisybrxj30jzh3vxb6h4vf";}
+  {name="kopete";value="0w91m5naywsk3f8lpi01lasr7vah39kdivzdrry8kc56v2ydsyzl";}
+  {name="korundum";value="08aqk800pfddj90lggqxrv5i3hd0qvlz10cw5yssrcn17jbgxhfr";}
+  {name="kpat";value="1xcmvpy3ic8znf8g3hxwzh2q0h5bz506pl3wy62xxqk7rgyip795";}
+  {name="kppp";value="0g06ri53shisy6kpqvzhd99hgixrn15m4xf72kg5ky82kgc26201";}
+  {name="kqtquickcharts";value="0b3m4v3zq7h8v2lhlmfp0zi84lwrpzz9ynl4fbjak0bn3xhk92d6";}
+  {name="krdc";value="176bwyiw1d0118khwb67ck2qcv40fn7sav8wnrj5l4ydwapawwcd";}
+  {name="kremotecontrol";value="0lnwas29fj6c4kc4hsgk08ibmvj4sagqlv4gcylr04bh75lwv417";}
+  {name="kreversi";value="0znp4aavhmlhwly2zddg9ag7rflkvpfydwhjql06gf6d15smzg78";}
+  {name="krfb";value="041hjw93wn9ny5yxvr9vd1azbj26lp4mdi1yq7ldb7fnrw2ckkmf";}
+  {name="kross-interpreters";value="044n632qvw3zxa396xkk57v2zr7g0m171s062nnpqjssy12yllvb";}
+  {name="kruler";value="1dyrn5i51yc72hif54r07wg0gyr2vxspg1sx4q0cp6f4niq3jl69";}
+  {name="ksaneplugin";value="0g43jycmlfi8cmhpishqjhs17da4jwd35w888xiwqhl4aa8pk3vd";}
+  {name="kscd";value="0bz9ryyjc3mlm3vj3cd7r1sapg1ml4nrb7silg6c9zrrswpj0mzd";}
+  {name="kshisen";value="13x9b60sm54d1kgp8znbv2f176nwp2cgj1rhs8p5v751vj03wdq1";}
+  {name="ksirk";value="0wmqpb9iq6zzja0s2iw20q1m56m5msf7rpy7247q26b68cwl9dxw";}
+  {name="ksnakeduel";value="0jsnmlz54ysv65da9762fpjv6nb8g52kh54ghl98dmiwfnhnrz8c";}
+  {name="ksnapshot";value="17vlacxpi4rlh3bjva1vz47s72w6j82r7hnlkc986plsx2jbcbby";}
+  {name="kspaceduel";value="0y1x2rmzx6alc1izi95i574ir0k1lsb69syxax9lpdfg0wh35646";}
+  {name="ksquares";value="0z1wxvqi49jik02l4111zz71al333rfh8af0kpf91sjakvyrfbcb";}
+  {name="kstars";value="1av66d9s18q51nc2gx72lkycax69v41p00s5ww6akyr2i4w6nz8c";}
+  {name="ksudoku";value="1iqm21n54mmrsj74yzm91kc8vr1bcfig9fwy2wz842xqcirv5jri";}
+  {name="ksystemlog";value="11c3a3z8asni99f4f5vmxh45miz2lb202iyi2a5dnf9m484mm3r7";}
+  {name="kteatime";value="0cq3rcd44rh8rsz3xag0jri4q4jkhvvcna4i5nbsawdy7v4c82d8";}
+  {name="ktimer";value="0qiy6bd9fsrhd48vnw30pdw3lk5y6j66yikjhxmsc1qki6jqg61j";}
+  {name="ktouch";value="1s8m8k459lrxkfm9kdcphh2cn3y677b0sa7r2ldgfp2zgqzpvzp2";}
+  {name="ktuberling";value="13wrqly2q4mipv0ii82sbxlxk9ssyjzlb24a0m10d31494p788a5";}
+  {name="kturtle";value="1f1l2d92c8wilw4md9gq8xcd2l4n80j1s9dcgirylkafigdgpzxa";}
+  {name="ktux";value="0ddfbqg5iy20j2v09ni70145gvkzkv8ylvg2ihw6imq6fajkz39z";}
+  {name="kubrick";value="19x9xvwcz9f6jjc7azksqgkbswzvwd75inmhrdkf1p1v9cpc35r6";}
+  {name="kuser";value="1rg6acqc8xn4pcl2yr4cba17s104zfwq2wpmsr3lpwz1nnk4mx9b";}
+  {name="kwalletmanager";value="0yj184vff0svbl5z5pcy0bnil5pad8a5skrhy8xhhlh34jardigc";}
+  {name="kwordquiz";value="0707488k4jn9snj187fnar35hjwz42gccqna4d1b85n7ckwyxn5g";}
+  {name="libkcddb";value="1hjd62wj62ijcm7rqx5wp5x7547x8l58mr2klavd1qnf0sw1xwc3";}
+  {name="libkcompactdisc";value="0l1ziwz6fs9j5mwbq806cfjlwv1ngad4kqfq5874bbrd8bynzzkf";}
+  {name="libkdcraw";value="1izcchcr1mrsjc1r53qzjqfxk1n8a5b70rxb54drn1r6xdp6l59c";}
+  {name="libkdeedu";value="1kmaxsi4nbi2qpwxbczkz9ddgf3mab1gpl5x84w231cx1n38dzv8";}
+  {name="libkdegames";value="1in1qh8pz92ls9w3chncbmbvj92bq71anxqbqqjg1wmh47dlbk0r";}
+  {name="libkexiv2";value="0nxiwjz0jx3n7kx90w5kr2i4k5znk4qvkkshadadn7gd2p9bzzz9";}
+  {name="libkipi";value="08d853ym54139jm60aac0ipc0db3ddfzxg3bdd11yvld7dmd1g91";}
+  {name="libkmahjongg";value="1vbnw2vkgf3f3r862ba328g52j08gzp4r026a6g1jwiplld3baxd";}
+  {name="libkomparediff2";value="1zcwrk74w16aklx4nz3zk80cfpdmfnbxw29dzyw2zcwg5i1595sf";}
+  {name="libksane";value="0m8a0kvxn9xknkdr7r57znkjn1j6vfaci750kl1jns22ivna61v8";}
+  {name="lokalize";value="1ym3b102x8hnz3nqmhbgfyq44i5jc3c4r5p1hyykvpycl06605jw";}
+  {name="lskat";value="13pyciq23j5cvrhl9qnmp8zvmas1m20ydb7cm83m35ksfy8n415j";}
+  {name="marble";value="0jn0nwzrxi50d85w95g42x1kaxgizvvlbxz0ra6rnbdm47lzyym3";}
+  {name="mplayerthumbs";value="10ihzw15h4m3wdr2dzjhhz8ps3kg005ymzcka7993xpkzl7c7mi3";}
+  {name="nepomuk-core";value="0gck3ci155skh6r8y41fsdw04aqzzq6wk5kycib46nz11xsnksnp";}
+  {name="nepomuk-widgets";value="0cq1b9d1a7gr3xbqblngikv21d9d1mzdynvfs48v8dchwyc9jgsp";}
+  {name="okteta";value="1j53c8xllyisrxh8bna31jr7dnc2sbymnywgzb8ayq7c1wi26gfl";}
+  {name="okular";value="0lf3h7xm0nr8830xmpc6c8g1jy1jjazw7srjv6zn4f1xnvh42zca";}
+  {name="oxygen-icons";value="0v66jnagccb12hyhav1l5zff636jxz678l2ins0rcg6qj8sph6p0";}
+  {name="pairs";value="1ly2svh604f6qdkpj14yjylrpi9ndwig17qp8v9jxqc8hys2s4iv";}
+  {name="palapeli";value="1lxfzwfmd5pnhkaaz5r3hcxjwh846yd9gjllk9128d5823qzj10a";}
+  {name="parley";value="0lvw8hgmnky9d9fz863sa2d7pcf6ja5yk47a91zj6gsx6jm37gai";}
+  {name="perlkde";value="0f1ilb6w0phnzxafqphg5hjjbfc210j3iyayyl4xr9ca7b0pd15j";}
+  {name="perlqt";value="15b8wwpqf2yr8xi5axkdjrbw9ii2wir3nb67lzh78x4ddwdy5p17";}
+  {name="picmi";value="1ah40655p1svq6ls6b5iyn2kxbn236awmsy8qg83sgbrmy674q7h";}
+  {name="poxml";value="0amja2narj6i3jsnp9xypg8lmishvhihzv4589zjialf3wdmmmnm";}
+  {name="print-manager";value="0j0sxqqi0zb7rhfhakaq1z301qzw2x2q36ygbzjcvrrmjs8l8wl2";}
+  {name="pykde4";value="0vj65vp6r6zlpxc4dy2y7lvczigsh7v4vljn631ilzj4la64dm0l";}
+  {name="qtruby";value="1q6z2c7y6jj7jvfycvn1s7xl0ir3fvilnp75id7w1l19bz0mw6gs";}
+  {name="qyoto";value="1ph3b2kff9b978k3nrnlxz9w074wyadscfiiv6wbf3l9cdd0qp5c";}
+  {name="rocs";value="1jv8g6a1mxrmzxl51j3plvyaj11brpiyxxwy5rpd9dfkf9fi3qvf";}
+  {name="smokegen";value="0ik34583gyh37rdchdm2flyh48wf00rawqi4fji0n9zacal2r48d";}
+  {name="smokekde";value="0y4fb71xdwxp858b345vm55i4sawm0yna9av3az5yy4xs2g6hji3";}
+  {name="smokeqt";value="1pnqc4bfsn8m2ajbaxsxbrbr0a6gdkhf5r5qz1d6sfjs14rjihdv";}
+  {name="step";value="1wsikcp7bak65rhdw17ppwykrghpxqmbvrh2bpnmsijn87g4rir1";}
+  {name="superkaramba";value="1wna1ywr63x1fhyq4vvk326ivyawdjhn172q8nhprvdck99wf73n";}
+  {name="svgpart";value="1yzzmrmw1a3j40gd24iyx0a1xxq6w6c89bjm8sd3z85mm9dgd24w";}
+  {name="sweeper";value="1y010w21p8kpjpcc429i4iimkfmyv824m8smfsw39544nnrgngsb";}
+  {name="umbrello";value="1jggv8gr092qsz0kskgw0z7g518zmg4ayzi42qyj8bz67j32mac2";}
+  {name="zeroconf-ioslave";value="0nfgwzfb6590sph92dq1h8kl99ckc3l2xcjj1zqqqfmm3g6airqb";}
+];
+modules=[
+{
+  module="kdemultimedia";
+  split=true;
+  pkgs=[
+    { name="audiocd-kio"; sane="audiocd_kio"; }
+    { name="dragon";  }
+    { name="ffmpegthumbs";  }
+    { name="juk";  }
+    { name="kmix";  }
+    { name="kscd";  }
+    { name="libkcddb";  }
+    { name="libkcompactdisc";  }
+    { name="mplayerthumbs";  }
+  ];
+}
+{
+  module="kdegraphics";
+  split=true;
+  pkgs=[
+    { name="gwenview";  }
+    { name="kamera";  }
+    { name="kcolorchooser";  }
+    { name="kdegraphics-mobipocket"; sane="kdegraphics_mobipocket"; }
+    { name="kdegraphics-strigi-analyzer"; sane="kdegraphics_strigi_analyzer"; }
+    { name="kdegraphics-thumbnailers"; sane="kdegraphics_thumbnailers"; }
+    { name="kgamma";  }
+    { name="kolourpaint";  }
+    { name="kruler";  }
+    { name="ksaneplugin";  }
+    { name="ksnapshot";  }
+    { name="libkdcraw";  }
+    { name="libkexiv2";  }
+    { name="libkipi";  }
+    { name="libksane";  }
+    { name="okular";  }
+    { name="svgpart";  }
+  ];
+}
+{
+  module="kdelibs";
+  split=true;
+  pkgs=[
+    { name="baloo"; }
+    { name="baloo-widgets"; sane="baloo_widgets"; }
+    { name="kdelibs";  }
+    { name="kfilemetadata";  }
+  ];
+}
+{
+  module="kdenetwork";
+  split=true;
+  pkgs=[
+    { name="kdenetwork-filesharing"; sane="kdenetwork_filesharing"; }
+    { name="kdenetwork-strigi-analyzers"; sane="kdenetwork_strigi_analyzers"; }
+    { name="zeroconf-ioslave";  }
+    { name="kget";  }
+    { name="kopete";  }
+    { name="kppp";  }
+    { name="krdc";  }
+    { name="krfb";  }
+  ];
+}
+{
+  module="kdeutils";
+  split=true;
+  pkgs=[
+    { name="ark";  }
+    { name="filelight";  }
+    { name="kcalc";  }
+    { name="kcharselect";  }
+    { name="kdf";  }
+    { name="kfloppy";  }
+    { name="kgpg";  }
+    { name="kremotecontrol";  }
+    { name="ktimer";  }
+    { name="kwalletmanager";  }
+    { name="print-manager"; sane="print_manager"; }
+    { name="superkaramba";  }
+    { name="sweeper";  }
+  ];
+}
+{
+  module="applications";
+  split=true;
+  pkgs=[
+    { name="kate";  }
+    { name="konsole";  }
+  ];
+}
+{
+  module="kdetoys";
+  split=true;
+  pkgs=[
+    { name="amor";  }
+    { name="kteatime";  }
+    { name="ktux";  }
+  ];
+}
+{
+  module="kdesdk";
+  split=true;
+  pkgs=[
+    { name="cervisia";  }
+    { name="dolphin-plugins"; sane="dolphin_plugins"; }
+    { name="kapptemplate";  }
+    { name="kcachegrind";  }
+    { name="kde-dev-scripts"; sane="kde_dev_scripts"; }
+    { name="kde-dev-utils"; sane="kde_dev_utils"; }
+    { name="kdesdk-kioslaves"; sane="kdesdk_kioslaves"; }
+    { name="kdesdk-strigi-analyzers"; sane="kdesdk_strigi_analyzers"; }
+    { name="kdesdk-thumbnailers"; sane="kdesdk_thumbnailers"; }
+    { name="kompare";  }
+    { name="libkomparediff2";  }
+    { name="lokalize";  }
+    { name="okteta";  }
+    { name="poxml";  }
+    { name="umbrello";  }
+  ];
+}
+{
+  module="kdegames";
+  split=true;
+  pkgs=[
+    { name="bomber";  }
+    { name="bovo";  }
+    { name="granatier";  }
+    { name="kajongg";  }
+    { name="kapman";  }
+    { name="katomic";  }
+    { name="kblackbox";  }
+    { name="kblocks";  }
+    { name="kbounce";  }
+    { name="kbreakout";  }
+    { name="kdiamond";  }
+    { name="kfourinline";  }
+    { name="kgoldrunner";  }
+    { name="kigo";  }
+    { name="killbots";  }
+    { name="kiriki";  }
+    { name="kjumpingcube";  }
+    { name="klickety";  }
+    { name="klines";  }
+    { name="kmahjongg";  }
+    { name="kmines";  }
+    { name="knavalbattle";  }
+    { name="knetwalk";  }
+    { name="kolf";  }
+    { name="kollision";  }
+    { name="konquest";  }
+    { name="kpat";  }
+    { name="kreversi";  }
+    { name="kshisen";  }
+    { name="ksirk";  }
+    { name="ksnakeduel";  }
+    { name="kspaceduel";  }
+    { name="ksquares";  }
+    { name="ksudoku";  }
+    { name="ktuberling";  }
+    { name="kubrick";  }
+    { name="libkdegames";  }
+    { name="libkmahjongg";  }
+    { name="lskat";  }
+    { name="palapeli";  }
+    { name="picmi";  }
+  ];
+}
+{
+  module="kdeedu";
+  split=true;
+  pkgs=[
+    { name="analitza";  }
+    { name="artikulate"; }
+    { name="blinken";  }
+    { name="cantor";  }
+    { name="kalgebra";  }
+    { name="kalzium";  }
+    { name="kanagram";  }
+    { name="kbruch";  }
+    { name="kgeography";  }
+    { name="khangman";  }
+    { name="kig";  }
+    { name="kiten";  }
+    { name="klettres";  }
+    { name="kmplot";  }
+    { name="kqtquickcharts"; }
+    { name="kstars";  }
+    { name="ktouch";  }
+    { name="kturtle";  }
+    { name="kwordquiz";  }
+    { name="libkdeedu";  }
+    { name="marble";  }
+    { name="pairs";  }
+    { name="parley";  }
+    { name="rocs";  }
+    { name="step";  }
+  ];
+}
+{
+  module="kdeadmin";
+  split=true;
+  pkgs=[
+    { name="kcron";  }
+    { name="ksystemlog";  }
+    { name="kuser";  }
+  ];
+}
+{
+  module="kdebindings";
+  split=true;
+  pkgs=[
+    { name="kimono";  }
+    { name="korundum";  }
+    { name="kross-interpreters"; sane="kross_interpreters"; }
+    { name="perlkde";  }
+    { name="perlqt";  }
+    { name="pykde4";  }
+    { name="qtruby";  }
+    { name="qyoto";  }
+    { name="smokegen";  }
+    { name="smokekde";  }
+    { name="smokeqt";  }
+  ];
+}
+{
+  module="kdeaccessibility";
+  split=true;
+  pkgs=[
+    { name="jovie";  }
+    { name="kaccessible";  }
+    { name="kmag";  }
+    { name="kmousetool";  }
+    { name="kmouth";  }
+  ];
+}
+{
+  module="kde-baseapps";
+sane="kde_baseapps";  split=true;
+  pkgs=[
+    { name="kde-baseapps"; sane="kde_baseapps"; }
+  ];
+}
+{ module="kactivities";  split=false;}
+{ module="kdeartwork";  split=false;
+  pkgs=[
+    { name="ColorSchemes"; }
+    { name="IconThemes"; }
+    { name="emoticons"; }
+    { name="kscreensaver"; }
+    { name="kwin-styles"; sane="kwin_styles";}
+    { name="styles"; }
+    { name="wallpapers"; }
+    { name="HighResolutionWallpapers"; }
+    { name="WeatherWallpapers"; }
+    { name="desktopthemes"; }
+  ];
+
+}
+{ module="kde-base-artwork"; sane="kde_base_artwork"; split=false;}
+{ module="kdelibs";  split=false;}
+{ module="kdepim";  split=false;}
+{ module="kdepimlibs";  split=false;}
+{ module="kdepim-runtime"; sane="kdepim_runtime"; split=false;}
+{ module="kdeplasma-addons"; sane="kdeplasma_addons"; split=false;}
+{ module="kde-runtime"; sane="kde_runtime"; split=false;}
+{ module="kde-wallpapers"; sane="kde_wallpapers"; split=false;}
+{ module="kdewebdev";  split=false;
+  pkgs=[
+    { name="klinkstatus"; }
+    { name="kfilereplace"; }
+    { name="kimagemapeditor"; }
+    { name="kommander"; }
+  ];
+
+}
+{ module="kde-workspace"; sane="kde_workspace"; split=false;}
+{ module="oxygen-icons"; sane="oxygen_icons"; split=false;}
+];
+}
diff --git a/pkgs/desktops/kde-4.13/kde-package/default.nix b/pkgs/desktops/kde-4.13/kde-package/default.nix
new file mode 100644
index 000000000000..6b4e1ba0ad87
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kde-package/default.nix
@@ -0,0 +1,129 @@
+{ callPackage, runCommand, stdenv, fetchurl, qt4, cmake, automoc4
+, release, branch, ignoreList, extraSubpkgs
+}:
+
+let
+  inherit (stdenv.lib) filter fold;
+  inherit (builtins) getAttr hasAttr remoteAttrs listToAttrs tail head;
+in
+rec {
+  manifest = import (./. + "/${release}.nix");
+
+  # src attribute for $name tarball
+  kdesrc = name: fetchurl {
+    url = "mirror://kde/" + (if manifest.stable then "" else "un")
+      + "stable/${release}/src/${name}-${release}.tar.xz";
+    sha256 = getAttr name manifest.hashes;
+  };
+
+  # Default meta attribute
+  defMeta = {
+    homepage = http://www.kde.org;
+    inherit branch;
+    platforms = stdenv.lib.platforms.linux;
+    inherit (qt4.meta) maintainers;
+  };
+
+  # KDE package built from the whole tarball
+  # This function is used both for monolithic modules and modules which are
+  # released as individual tarballs
+  kdeMonoPkg = name: let n_ = name; in a@{meta, name ? n_, version ? release, ...}:
+    stdenv.mkDerivation ({
+      name = "${name}-${version}";
+      src = kdesrc name;
+      meta = defMeta // meta;
+      enableParallelBuilding = true;
+    } // (removeAttrs a [ "meta" "name" ]));
+
+  # kdeMonoPkg wrapper for modules splitted upstream compatible with combinePkgs
+  # API.
+  kdeSplittedPkg = module: {name, sane ? name}: kdeMonoPkg name;
+
+  # Build subdirectory ${subdir} of tarball ${module}-${release}.tar.xz
+  kdeSubdirPkg = module:
+    {name, subdir ? name, sane ? name}:
+    let name_ = name; in
+    a@{cmakeFlags ? [], name ? name_, meta ? {}, ...}:
+    stdenv.mkDerivation ({
+      name = "${name}-${release}";
+      src = kdesrc module;
+      cmakeFlags =
+        [ "-DDISABLE_ALL_OPTIONAL_SUBDIRECTORIES=TRUE"
+          "-DBUILD_doc=TRUE"
+          "-DBUILD_${subdir}=TRUE"
+        ] ++ cmakeFlags;
+      meta = defMeta // meta;
+      enableParallelBuilding = module.enableParallelBuilding or true;
+    } // (removeAttrs a [ "meta" "name" "cmakeFlags" ]));
+
+  # A KDE monolithic module
+  kdeMonoModule = name: path: callPackage path { kde = kdeMonoPkg name; };
+
+  # Combine packages in one module.
+  # Arguments:
+  #  * pkgFun --- a function of the following signature:
+  #               module: manifest_attrs: manual_attrs: derivation;
+  #  * module --- name of the module
+  #  * pkgs --- list of packages in manifest format
+  combinePkgs = pkgFun: module: pkgs:
+    let
+      f = p@{name, ...}:
+        callPackage (./.. + "/${module}/${name}.nix") { kde = pkgFun module p; };
+      list = map f pkgs;
+      attrs = listToAttrs (map
+        ({name, sane ? name, ...}@p: { name = sane; value = f p; })
+        pkgs);
+    in
+      runCommand "${module}-${release}"
+      ({passthru = attrs // {
+         propagatedUserEnvPackages = list;
+         projects = attrs;
+       };})
+        ''
+          mkdir -pv $out/nix-support
+          echo "${toString list}" | tee $out/nix-support/propagated-user-env-packages
+        '';
+
+  # Given manifest module data, return the module
+  kdeModule = { module, sane ? module, split, pkgs ? [] }:
+    let
+      pkgs_ = filterPkgs module pkgs;
+    in
+    # Module is splitted by upstream
+    if split then combinePkgs kdeSplittedPkg module pkgs_
+    # Monolithic module
+    else if pkgs == [] then kdeMonoModule module (./.. + "/${module}.nix")
+    # Module is splitted by us
+    else combinePkgs kdeSubdirPkg module pkgs_;
+
+  # The same, as nameValuePair with sane name
+  kdeModuleNV = a@{ module, sane ? module, ... }:
+    { name = sane; value = kdeModule a; };
+
+  filterPkgs = module: (p:
+      removeNames (stdenv.lib.attrByPath [module] [] ignoreList) p
+      ++ (stdenv.lib.attrByPath [module] [] extraSubpkgs));
+
+  # Remove attrsets with x.name in subst. Optimized for empty subst.
+  removeNames = subst: big:
+    fold (s: out: filter (x: x.name != s) out) big subst;
+
+  modules = listToAttrs (map kdeModuleNV manifest.modules);
+
+  splittedModuleList =
+    let
+      splitted = filter (a: a ? pkgs) manifest.modules;
+      names = map ({module, sane ? module, ...}: sane) splitted;
+    in
+    map (m: m.projects) (stdenv.lib.attrVals names modules);
+
+  individual =
+    stdenv.lib.zipAttrsWith
+    (
+      name: list:
+      if tail list == []
+      then head list
+      else abort "Multiple modules define ${name}"
+    )
+    splittedModuleList;
+}
diff --git a/pkgs/desktops/kde-4.13/kde-package/kde-manifest.sh b/pkgs/desktops/kde-4.13/kde-package/kde-manifest.sh
new file mode 100755
index 000000000000..e964ce3ddc11
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kde-package/kde-manifest.sh
@@ -0,0 +1,146 @@
+#! /bin/sh
+
+# Usage: download kde release to $dir, then run
+# $0 $dir
+
+dir="$1"
+
+# Detect release number & whether it is a stable release
+if [[ ! -d "${dir}" ]]; then
+  echo "${dir} is not a directory (or doesn't exist)!" >&2
+  exit 1
+fi
+
+release=$(ls "${dir}"/kdelibs-*.tar.xz | \
+  sed -e 's/.*kdelibs-//' -e 's/\.tar\.xz//')
+
+if [[ ${release##*.} -gt 50 ]]; then
+  stable="false"
+else
+  stable="true"
+fi
+
+echo "Detected release ${release}" >&2
+
+declare -A hash
+declare -A modules
+declare -a packages
+declare -a top_level
+
+# xsltproc output declares -A module
+if [[ ! -f kde_projects.xml ]]; then
+  curl -O -J http://projects.kde.org/kde_projects.xml
+fi
+eval `xsltproc kde-submodules.xslt kde_projects.xml`
+
+module[kde-baseapps]=kde-baseapps
+unset module[kactivities]
+
+print_sane() {
+  echo "Called print_sane $1" >&2
+  sane="${1//[^a-z0-9_]/_}"
+  if [[ "$sane" != "$1" ]]; then
+    echo "Sane version is $sane" >&2
+    echo -n "sane=\"$sane\";"
+  fi
+}
+
+for i in `cd "${dir}"; ls *-${release}.tar.xz`; do
+  package=${i%-${release}.tar.xz}
+  packages+=( "$package" )
+  echo -n "${package}.. " >&2
+  hash[$package]=$(nix-hash --type sha256 --flat --base32 "${dir}/${i}")
+  echo -n ${hash[$package]} >&2
+
+  if [ -n "${module[$package]}" ]; then
+    m="${module[$package]}"
+    echo " (${m})" >&2
+    modules[$m]=1
+  else
+    top_level+=( "$package" )
+    echo " (top-level)" >&2
+  fi
+  #nix-store --add-fixed sha256 "${dir}/${i}" >&2
+done
+
+
+print_pkg_hash() {
+  echo "  {name=\"${1}\";value=\"${hash[$1]}\";}"
+}
+
+print_hashes(){
+  echo "hashes=builtins.listToAttrs["
+  for p in "${packages[@]}"; do print_pkg_hash "$p"; done
+  echo "];"
+}
+
+print_split_module(){
+  echo -n "$1:" >&2
+  echo -e "{\n  module=\"$1\";"
+  print_sane "$1"
+  echo "  split=true;"
+  echo "  pkgs=["
+  for p in "${packages[@]}"; do
+    if [[ "${module[$p]}" == "$1" ]]; then
+      echo -n "    { name=\"$p\"; "
+      print_sane "$p"
+      echo " }"
+      echo -n " $p" >&2
+    fi
+  done
+  echo "  ];"
+  echo "}"
+  echo >&2
+}
+
+print_mono_module(){
+  echo -en "{ module=\"$1\"; "
+  print_sane "$1"
+  echo -n "$1 ... " >&2
+  echo -n " split=false;"
+  cml="$1-$release/CMakeLists.txt"
+  tar -xf "${dir}/$1-${release}.tar.xz" "$cml"
+  if grep '^[^#]*add_subdirectory' $cml >/dev/null; then
+    if grep '^[^#]*add_subdirectory' $cml | grep -v macro_optional_add_subdirectory >/dev/null; then
+      echo " is monolithic (has unconditionally added subdirs)" >&2
+    else
+      subdirs=( `grep '^[^#]*add_subdirectory' $cml |
+        sed -e 's/[^#]*add_subdirectory *( *\(.*\) *)/\1/' |
+        grep -v '\(doc\|cmake\)'` )
+      echo " seems splittable, subdirs: ${subdirs[*]}" >&2
+      echo -e "\n  pkgs=["
+      for s in "${subdirs[@]}"; do
+        echo -en "    {"
+		echo -n " name=\"${s//\//-}\"; "
+        print_sane "$s"
+        if [[ $s != "${s//\//-}" ]]; then
+          echo -n "subdir=\"$s\"; "
+        fi
+        echo "}"
+      done
+      echo -e "  ];\n"
+    fi
+  else
+    echo " is monolithic (has no subdirs)" >&2
+  fi
+  rm $cml
+  rmdir $1-$release
+  echo "}"
+}
+
+print_modules(){
+  echo "modules=["
+  echo "Printing modules splitted by upstream" >&2
+  for m in "${!modules[@]}"; do print_split_module "$m"; done
+  echo >&2
+  echo "Printing modules not splitted by upstream (${top_level[*]})" >&2
+  for m in "${top_level[@]}"; do print_mono_module "$m"; done
+  echo "];"
+}
+
+echo "Writing ${release}.nix" >&2
+exec > "${release}.nix"
+echo "{stable=${stable};"
+print_hashes
+print_modules
+echo "}"
diff --git a/pkgs/desktops/kde-4.13/kde-package/kde-submodules.xslt b/pkgs/desktops/kde-4.13/kde-package/kde-submodules.xslt
new file mode 100644
index 000000000000..952a05a9d274
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kde-package/kde-submodules.xslt
@@ -0,0 +1,22 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<!-- xslt file for http://projects.kde.org/kde_projects.xml -->
+
+<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
+
+	<xsl:output method="text" />
+	<xsl:template match="/">
+		<xsl:for-each select="kdeprojects/component[@identifier='kde']">
+			<xsl:text>declare -A module</xsl:text>
+			<xsl:for-each select="module">
+				<xsl:variable name="module" select='@identifier' />
+				<xsl:for-each select=".//project[repo]">
+					<xsl:text>module["</xsl:text>
+					<xsl:value-of select='@identifier' />
+					<xsl:text>"]="</xsl:text>
+					<xsl:value-of select="$module" />
+					<xsl:text>"</xsl:text>
+				</xsl:for-each>
+			</xsl:for-each>
+		</xsl:for-each>
+	</xsl:template>
+</xsl:stylesheet>
diff --git a/pkgs/desktops/kde-4.13/kde-runtime.nix b/pkgs/desktops/kde-4.13/kde-runtime.nix
new file mode 100644
index 000000000000..1c9706f4f4bf
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kde-runtime.nix
@@ -0,0 +1,24 @@
+{ kde, kdelibs, bzip2, libssh, exiv2, attica, qca2
+, libcanberra, virtuoso, samba, libjpeg, ntrack, pkgconfig, xz, pulseaudio
+, networkmanager, kactivities, kdepimlibs, openexr, ilmbase, gpgme
+}:
+
+kde {
+  buildInputs = [
+    kdelibs attica xz bzip2 libssh libjpeg exiv2 ntrack
+    qca2 samba libcanberra pulseaudio gpgme
+    networkmanager kactivities kdepimlibs openexr
+#todo: add openslp
+#todo: gpgme can't be found because cmake module is provided by kdepimlibs which are found too late
+  ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  NIX_CFLAGS_COMPILE = "-I${ilmbase}/include/OpenEXR";
+
+  passthru.propagatedUserEnvPackages = [ virtuoso ];
+
+  meta = {
+    license = "LGPL";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kde-wallpapers.nix b/pkgs/desktops/kde-4.13/kde-wallpapers.nix
new file mode 100644
index 000000000000..393d90824ebe
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kde-wallpapers.nix
@@ -0,0 +1,17 @@
+{ kde, cmake }:
+
+kde {
+  nativeBuildInputs = [ cmake ];
+
+  patches = [ ./files/kde-wallpapers-buildsystem.patch ];
+
+  cmakeFlags = "-DWALLPAPER_INSTALL_DIR=share/wallpapers";
+
+  outputHashAlgo = "sha256";
+  outputHashMode = "recursive";
+  outputHash = "1yg9c780xdxa60bw832cqj60v87cbvjxp27k6gacj2lwk7rm5hwg";
+
+  meta = {
+    description = "Wallpapers for KDE";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kde-workspace.nix b/pkgs/desktops/kde-4.13/kde-workspace.nix
new file mode 100644
index 000000000000..39e9c10a0fbe
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kde-workspace.nix
@@ -0,0 +1,46 @@
+{ kde, kdelibs, qimageblitz, libdbusmenu_qt, xorg, lm_sensors
+, pciutils, libraw1394, libusb1, python, libqalculate, akonadi
+, xkeyboard_config, kdepimlibs, pam, boost, gpsd, prison
+, libjpeg, pkgconfig, kactivities, qjson, udev, fetchurl
+}:
+
+kde {
+
+  version = "4.11.6";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/4.12.2/src/kde-workspace-4.11.6.tar.xz";
+    sha256 = "0lk3k9zl4x4il5dqpw7mf25gv8a3y48fd3jq3jvgmwwlviwcpcz1";
+  };
+
+#todo: wayland, xmms,   libusb isn't found
+  buildInputs =
+    [ kdelibs qimageblitz libdbusmenu_qt xorg.libxcb xorg.xcbutilimage libjpeg 
+      xorg.xcbutilrenderutil xorg.xcbutilkeysyms xorg.libpthreadstubs xorg.libXdmcp
+      xorg.libxkbfile xorg.libXcomposite  xorg.libXtst
+      xorg.libXdamage
+
+      python boost qjson lm_sensors gpsd libraw1394 pciutils udev
+      akonadi pam libusb1 libqalculate kdepimlibs  prison
+      kactivities
+    ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  preConfigure =
+   ''
+     # Fix incorrect path to kde4-config.
+     substituteInPlace startkde.cmake --replace '$bindir/kde4-config' ${kdelibs}/bin/kde4-config
+
+     # Fix the path to the keyboard configuration files.
+     substituteInPlace kcontrol/keyboard/xkb_rules.cpp \
+       --replace /usr/share/X11 ${xkeyboard_config}/etc/X11
+   '';
+
+  enableParallelBuilding = false; # frequent problems on Hydra
+
+  meta = {
+    description = "KDE workspace components such as Plasma, Kwin and System Settings";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeaccessibility/jovie.nix b/pkgs/desktops/kde-4.13/kdeaccessibility/jovie.nix
new file mode 100644
index 000000000000..d38c80c4c36a
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeaccessibility/jovie.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs, speechd }:
+
+kde {
+  buildInputs = [ kdelibs speechd ];
+
+  meta = {
+    description = "Text-to-speech synthesis daemon";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeaccessibility/kaccessible.nix b/pkgs/desktops/kde-4.13/kdeaccessibility/kaccessible.nix
new file mode 100644
index 000000000000..98fae7c983f8
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeaccessibility/kaccessible.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs, speechd }:
+
+kde {
+  buildInputs = [ kdelibs speechd ];
+
+  meta = {
+    description = "Bridge that provides accessibility services to applications";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeaccessibility/kmag.nix b/pkgs/desktops/kde-4.13/kdeaccessibility/kmag.nix
new file mode 100644
index 000000000000..606c61cddb63
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeaccessibility/kmag.nix
@@ -0,0 +1,10 @@
+{ kde, kdelibs }:
+
+kde {
+#todo: package qaccessibilityclient
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "Screen magnifier for KDE";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeaccessibility/kmousetool.nix b/pkgs/desktops/kde-4.13/kdeaccessibility/kmousetool.nix
new file mode 100644
index 000000000000..8e0caa76ed9c
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeaccessibility/kmousetool.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs, libXtst, libXt }:
+
+kde {
+  buildInputs = [ kdelibs libXtst libXt ];
+
+  meta = {
+    description = "A program that clicks the mouse for you";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeaccessibility/kmouth.nix b/pkgs/desktops/kde-4.13/kdeaccessibility/kmouth.nix
new file mode 100644
index 000000000000..4159501967cd
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeaccessibility/kmouth.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "A type-and-say front end for speech synthesizers";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeadmin/kcron.nix b/pkgs/desktops/kde-4.13/kdeadmin/kcron.nix
new file mode 100644
index 000000000000..f585461af381
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeadmin/kcron.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "Configure and schedule tasks";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeadmin/ksystemlog.nix b/pkgs/desktops/kde-4.13/kdeadmin/ksystemlog.nix
new file mode 100644
index 000000000000..88757a6b91c7
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeadmin/ksystemlog.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "System log viewer tool";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeadmin/kuser.nix b/pkgs/desktops/kde-4.13/kdeadmin/kuser.nix
new file mode 100644
index 000000000000..6118cf558bbd
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeadmin/kuser.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs, kdepimlibs }:
+
+kde {
+  buildInputs = [ kdelibs kdepimlibs ];
+
+  meta = {
+    description = "User management tool";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeartwork/ColorSchemes.nix b/pkgs/desktops/kde-4.13/kdeartwork/ColorSchemes.nix
new file mode 100644
index 000000000000..acccf66976fc
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeartwork/ColorSchemes.nix
@@ -0,0 +1,11 @@
+{ kde, kdelibs }:
+
+kde {
+  name = "kde-color-schemes";
+
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "Additional KDE color schemes";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeartwork/FindXscreensaver.cmake b/pkgs/desktops/kde-4.13/kdeartwork/FindXscreensaver.cmake
new file mode 100644
index 000000000000..499ed75268e9
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeartwork/FindXscreensaver.cmake
@@ -0,0 +1,73 @@
+#Macro to find xscreensaver directory
+
+# Copyright (c) 2006, Laurent Montel, <montel@kde.org>
+#
+# Redistribution and use is allowed according to the terms of the BSD license.
+# For details see the accompanying COPYING-CMAKE-SCRIPTS file.
+
+if (NOT XSCREENSAVER_FOUND)
+  FIND_PATH(XSCREENSAVER_DIR deco
+    HINTS
+      ${KDE4_INCLUDE_DIR}
+    PATHS
+      /usr
+      /usr/local
+      /opt/local
+      /usr/X11R6
+      /opt/kde
+      /opt/kde3
+      /usr/kde
+      /usr/local/kde
+      /usr/local/xscreensaver
+      /usr/openwin/lib/xscreensaver
+      /etc
+    PATH_SUFFIXES
+      lib${LIB_SUFFIX}/xscreensaver
+      lib${LIB_SUFFIX}/misc/xscreensaver
+      lib/xscreensaver
+      lib64/xscreensaver
+      lib/misc/xscreensaver
+      libexec/xscreensaver
+      bin/xscreensaver-hacks
+      hacks)
+  message(STATUS "XSCREENSAVER_DIR <${XSCREENSAVER_DIR}>")
+
+  FIND_PATH(XSCREENSAVER_CONFIG_DIR deco.xml
+    PATHS
+    ${KDE4_INCLUDE_DIR}
+    /usr/
+    /usr/local/
+    /opt/local/
+    /usr/X11R6/
+    /opt/kde/
+    /opt/kde3/
+    /usr/kde/
+    /usr/local/kde/
+    /usr/openwin/lib/xscreensaver/
+    /etc/
+    PATH_SUFFIXES xscreensaver xscreensaver/config share/xscreensaver/config
+  )
+  MESSAGE(STATUS "XSCREENSAVER_CONFIG_DIR :<${XSCREENSAVER_CONFIG_DIR}>")
+
+endif(NOT XSCREENSAVER_FOUND)
+
+#MESSAGE(STATUS "XSCREENSAVER_CONFIG_DIR :<${XSCREENSAVER_CONFIG_DIR}>")
+#MESSAGE(STATUS "XSCREENSAVER_DIR :<${XSCREENSAVER_DIR}>")
+
+# Need to fix hack
+if(XSCREENSAVER_DIR AND XSCREENSAVER_CONFIG_DIR)
+    set(XSCREENSAVER_FOUND TRUE)
+endif(XSCREENSAVER_DIR AND XSCREENSAVER_CONFIG_DIR)
+
+if (XSCREENSAVER_FOUND)
+  if (NOT Xscreensaver_FIND_QUIETLY)
+    message(STATUS "Found XSCREENSAVER_CONFIG_DIR <${XSCREENSAVER_CONFIG_DIR}>")
+  endif (NOT Xscreensaver_FIND_QUIETLY)
+else (XSCREENSAVER_FOUND)
+  if (Xscreensaver_FIND_REQUIRED)
+    message(FATAL_ERROR "XScreenSaver not found")
+  endif (Xscreensaver_FIND_REQUIRED)
+endif (XSCREENSAVER_FOUND)
+
+
+MARK_AS_ADVANCED(XSCREENSAVER_DIR XSCREENSAVER_CONFIG_DIR)
diff --git a/pkgs/desktops/kde-4.13/kdeartwork/HighResolutionWallpapers.nix b/pkgs/desktops/kde-4.13/kdeartwork/HighResolutionWallpapers.nix
new file mode 100644
index 000000000000..edffca1562e1
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeartwork/HighResolutionWallpapers.nix
@@ -0,0 +1,11 @@
+{ kde, kdelibs }:
+
+kde rec {
+  name = "kde-wallpapers-high-resolution";
+
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "KDE wallpapers in high resolution";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeartwork/IconThemes.nix b/pkgs/desktops/kde-4.13/kdeartwork/IconThemes.nix
new file mode 100644
index 000000000000..43071e8bd142
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeartwork/IconThemes.nix
@@ -0,0 +1,13 @@
+{ kde, kdelibs }:
+
+kde {
+  name = "kdeartwork-icon-themes";
+
+  # Sources contain primary and kdeclassic as well but they're not installed
+
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "KDE nuvola and mono icon themes";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeartwork/WeatherWallpapers.nix b/pkgs/desktops/kde-4.13/kdeartwork/WeatherWallpapers.nix
new file mode 100644
index 000000000000..947e5e17ab0c
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeartwork/WeatherWallpapers.nix
@@ -0,0 +1,11 @@
+{ kde, kdelibs }:
+
+kde rec {
+  name = "kde-weather-wallpapers";
+
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "Additional KDE wallpapers (weather)";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeartwork/desktopthemes.nix b/pkgs/desktops/kde-4.13/kdeartwork/desktopthemes.nix
new file mode 100644
index 000000000000..93dd361af738
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeartwork/desktopthemes.nix
@@ -0,0 +1,11 @@
+{ kde, kdelibs }:
+
+kde {
+  name = "kde-desktop-themes";
+
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "Additional KDE desktop themes";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeartwork/emoticons.nix b/pkgs/desktops/kde-4.13/kdeartwork/emoticons.nix
new file mode 100644
index 000000000000..5ef9f78a7195
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeartwork/emoticons.nix
@@ -0,0 +1,11 @@
+{ kde, kdelibs }:
+
+kde {
+  name = "kde-emotion-icons";
+
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "Additional KDE emotion icons (smiles)";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeartwork/kscreensaver.nix b/pkgs/desktops/kde-4.13/kdeartwork/kscreensaver.nix
new file mode 100644
index 000000000000..84cb008056e4
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeartwork/kscreensaver.nix
@@ -0,0 +1,15 @@
+{ kde, kdelibs, xscreensaver, kde_workspace, eigen, libkexiv2, libXt, pkgconfig }:
+
+kde {
+  buildInputs = [ kdelibs xscreensaver kde_workspace eigen libkexiv2 libXt ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  prePatch = "cp -v ${./FindXscreensaver.cmake} cmake/modules/FindXscreensaver.cmake";
+
+  cmakeFlags = [ "-DBUILD_asciiquarium:BOOL=ON" ];
+
+  meta = {
+    description = "KDE screensavers";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeartwork/kwin-styles.nix b/pkgs/desktops/kde-4.13/kdeartwork/kwin-styles.nix
new file mode 100644
index 000000000000..b5d769b216db
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeartwork/kwin-styles.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs, kde_workspace }:
+
+kde {
+  buildInputs = [ kdelibs kde_workspace ];
+
+  meta = {
+    description = "Styles for KWin";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeartwork/styles.nix b/pkgs/desktops/kde-4.13/kdeartwork/styles.nix
new file mode 100644
index 000000000000..6a1306c37100
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeartwork/styles.nix
@@ -0,0 +1,11 @@
+{ kde, kdelibs }:
+
+kde rec {
+  name = "kde-style-phase";
+
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "Phase, a widget style for KDE";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeartwork/wallpapers.nix b/pkgs/desktops/kde-4.13/kdeartwork/wallpapers.nix
new file mode 100644
index 000000000000..7c9846fbf9e8
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeartwork/wallpapers.nix
@@ -0,0 +1,11 @@
+{ kde, kdelibs }:
+
+kde rec {
+  name = "kdeartwork-wallpapers";
+
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "Additional KDE wallpapers";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdebindings/perlqt.nix b/pkgs/desktops/kde-4.13/kdebindings/perlqt.nix
new file mode 100644
index 000000000000..48eed141ce64
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdebindings/perlqt.nix
@@ -0,0 +1,14 @@
+{ kde, cmake, smokeqt, perl }:
+
+kde {
+
+  # TODO: qscintilla2, qwt5
+
+  buildInputs = [ smokeqt perl ];
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "Perl bindings for Qt library";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdebindings/pykde4.nix b/pkgs/desktops/kde-4.13/kdebindings/pykde4.nix
new file mode 100644
index 000000000000..64e196452e31
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdebindings/pykde4.nix
@@ -0,0 +1,32 @@
+{ kde, kdelibs, python, sip, pyqt4, kdepimlibs, shared_desktop_ontologies,
+  polkit_qt_1, boost, lndir, pkgconfig }:
+
+let pydir = "lib/python${python.majorVersion}"; in
+
+kde {
+
+  # todo: polkit isn't found by the build system
+
+  buildInputs = [
+    python kdepimlibs shared_desktop_ontologies
+    boost polkit_qt_1
+  ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  propagatedBuildInputs = [ pyqt4 sip ];
+
+  preConfigure =
+    ''
+      # Symlink PyQt into PyKDE.  This is necessary because PyQt looks
+      # in its PyQt4/uic/widget-plugins directory for plugins, and KDE
+      # needs to install a plugin.
+      mkdir -pv $out/${pydir}
+      ${lndir}/bin/lndir ${pyqt4}/${pydir} $out/${pydir}
+      cmakeFlagsArray=( "-DSIP_DEFAULT_SIP_DIR=$prefix/share/sip" )
+    '';
+
+  meta = {
+    description = "Python bindings for KDE";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdebindings/qtruby-install-prefix.patch b/pkgs/desktops/kde-4.13/kdebindings/qtruby-install-prefix.patch
new file mode 100644
index 000000000000..bd95a0d8bd3d
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdebindings/qtruby-install-prefix.patch
@@ -0,0 +1,15 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 33078b4..30aec0e 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -31,8 +31,8 @@ if (NOT COMPILE_RUBY)
+     return()
+ endif (NOT COMPILE_RUBY)
+ 
+-SET(CUSTOM_RUBY_SITE_ARCH_DIR ${RUBY_SITEARCH_DIR} CACHE DIR "custom installation directory for ruby binary extension" )
+-SET(CUSTOM_RUBY_SITE_LIB_DIR ${RUBY_SITELIB_DIR} CACHE DIR "custom installation directory for ruby extension" )
++string(REPLACE "${RUBY_ROOT_DIR}" "${CMAKE_INSTALL_PREFIX}" CUSTOM_RUBY_SITE_ARCH_DIR ${RUBY_SITEARCH_DIR})
++string(REPLACE "${RUBY_ROOT_DIR}" "${CMAKE_INSTALL_PREFIX}" CUSTOM_RUBY_SITE_LIB_DIR ${RUBY_SITELIB_DIR})
+ 
+ # compute an overall version number which can be compared at once
+ MATH(EXPR RUBY_VERSION_NUMBER "${RUBY_VERSION_MAJOR}*10000 + ${RUBY_VERSION_MINOR}*100 + ${RUBY_VERSION_PATCH}")
diff --git a/pkgs/desktops/kde-4.13/kdebindings/qtruby.nix b/pkgs/desktops/kde-4.13/kdebindings/qtruby.nix
new file mode 100644
index 000000000000..03e9dc9a007f
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdebindings/qtruby.nix
@@ -0,0 +1,20 @@
+{ kde, cmake, smokeqt, ruby }:
+
+kde {
+
+ # TODO: scintilla2, qwt5
+
+  buildInputs = [ smokeqt ruby ];
+
+  nativeBuildInputs = [ cmake ];
+
+  # The patch is not ready for upstream submmission.
+  # I should add an option() instead.
+  patches = [ ./qtruby-install-prefix.patch ];
+
+  cmakeFlags="-DRUBY_ROOT_DIR=${ruby}";
+
+  meta = {
+    description = "Ruby bindings for Qt library";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdebindings/smokegen-CMakeLists.txt-nix.patch b/pkgs/desktops/kde-4.13/kdebindings/smokegen-CMakeLists.txt-nix.patch
new file mode 100644
index 000000000000..f0811d335a73
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdebindings/smokegen-CMakeLists.txt-nix.patch
@@ -0,0 +1,13 @@
+--- smokegen-4.10.5.orig/CMakeLists.txt 2013-06-28 17:14:50.000000000 +0000
++++ smokegen-4.10.5/CMakeLists.txt 2013-07-31 19:15:17.000000000 +0000
+@@ -36,6 +36,10 @@
+ set (CMAKE_SKIP_BUILD_RPATH FALSE)
+ set (CMAKE_SKIP_RPATH FALSE)
+
++# add the automatically determined parts of the RPATH
++# which point to directories outside the build tree to the install RPATH
++SET(CMAKE_INSTALL_RPATH_USE_LINK_PATH TRUE)
++
+ configure_file( ${CMAKE_CURRENT_SOURCE_DIR}/config.h.in config.h @ONLY )
+
+ add_executable(smokegen ${generator_SRC})
\ No newline at end of file
diff --git a/pkgs/desktops/kde-4.13/kdebindings/smokegen-nix.patch b/pkgs/desktops/kde-4.13/kdebindings/smokegen-nix.patch
new file mode 100644
index 000000000000..53257e836e04
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdebindings/smokegen-nix.patch
@@ -0,0 +1,13 @@
+diff -urN smokegen-4.10.5.orig/cmake/SmokeConfig.cmake.in smokegen-4.10.5/cmake/SmokeConfig.cmake.in
+--- smokegen-4.10.5.orig/cmake/SmokeConfig.cmake.in	2013-06-28 17:14:50.000000000 +0000
++++ smokegen-4.10.5/cmake/SmokeConfig.cmake.in	2013-07-30 21:26:33.000000000 +0000
+@@ -80,8 +80,7 @@
+ set(SMOKE_API_BIN "@SMOKE_API_BIN@")
+ 
+ find_library(SMOKE_BASE_LIBRARY smokebase 
+-              PATHS "@SMOKE_LIBRARY_PREFIX@"
+-              NO_DEFAULT_PATH)
++              PATHS "@SMOKE_LIBRARY_PREFIX@")
+ 
+ if (NOT SMOKE_BASE_LIBRARY)
+     if (Smoke_FIND_REQUIRED)
diff --git a/pkgs/desktops/kde-4.13/kdebindings/smokegen.nix b/pkgs/desktops/kde-4.13/kdebindings/smokegen.nix
new file mode 100644
index 000000000000..a80574ff67ab
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdebindings/smokegen.nix
@@ -0,0 +1,13 @@
+{ kde, qt4, cmake }:
+
+kde {
+  buildInputs = [ qt4 ];
+  nativeBuildInputs = [ cmake ];
+
+  patches = [ ./smokegen-nix.patch ./smokegen-CMakeLists.txt-nix.patch ];
+
+  meta = {
+    description = "C++ parser used to generate language bindings for Qt/KDE";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdebindings/smokekde.nix b/pkgs/desktops/kde-4.13/kdebindings/smokekde.nix
new file mode 100644
index 000000000000..4474c1d9731e
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdebindings/smokekde.nix
@@ -0,0 +1,19 @@
+{ kde, cmake, smokeqt, kdelibs, akonadi, kdepimlibs, okular
+, shared_desktop_ontologies, attica, pkgconfig }:
+
+kde {
+
+  # TODO: attica, akonadi and kdepimlibs are disabled due to smokegen crash
+  # okular is disabled because the code generated is broken
+  buildInputs = [
+    smokeqt kdelibs shared_desktop_ontologies
+  ];
+
+  nativeBuildInputs = [ cmake pkgconfig ];
+
+  LD_LIBRARY_PATH = "${smokeqt}/lib/";
+
+  meta = {
+    description = "SMOKE bindings for kdelibs";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdebindings/smokeqt.nix b/pkgs/desktops/kde-4.13/kdebindings/smokeqt.nix
new file mode 100644
index 000000000000..72b267e43c5e
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdebindings/smokeqt.nix
@@ -0,0 +1,15 @@
+{ kde, qt4, cmake, phonon, qimageblitz, smokegen }:
+
+kde {
+
+# TODO: Qwt5, QScintilla2
+
+  propagatedBuildInputs = [ qt4 phonon qimageblitz ];
+  nativeBuildInputs = [ cmake ];
+  propagatedNativeBuildInputs = [ smokegen ];
+
+  meta = {
+    description = "C++ parser used to generate language bindings for Qt/KDE";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/analitza.nix b/pkgs/desktops/kde-4.13/kdeedu/analitza.nix
new file mode 100644
index 000000000000..74c3a1ebb200
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/analitza.nix
@@ -0,0 +1,8 @@
+{ kde, kdelibs, readline }:
+kde {
+  buildInputs = [ kdelibs readline ];
+
+  meta = {
+    description = "Library part of KAlgebra";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/artikulate.nix b/pkgs/desktops/kde-4.13/kdeedu/artikulate.nix
new file mode 100644
index 000000000000..3f418cc59200
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/artikulate.nix
@@ -0,0 +1,11 @@
+{ kde, kdelibs, pkgconfig, qt_gstreamer }:
+kde {
+
+  buildInputs = [ kdelibs qt_gstreamer ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  meta = {
+    description = "Pronunciation training";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/blinken.nix b/pkgs/desktops/kde-4.13/kdeedu/blinken.nix
new file mode 100644
index 000000000000..cdf9728833c2
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/blinken.nix
@@ -0,0 +1,8 @@
+{ kde, kdelibs }:
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "Memory Enhancement Game";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/cantor.nix b/pkgs/desktops/kde-4.13/kdeedu/cantor.nix
new file mode 100644
index 000000000000..a8cd2e44957a
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/cantor.nix
@@ -0,0 +1,13 @@
+{ kde, kdelibs, libspectre, analitza, R, pkgconfig, libqalculate, python }:
+kde {
+
+# TODO: R is not found
+
+  buildInputs = [ kdelibs libspectre analitza R libqalculate python ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  meta = {
+    description = "KDE Frontend to Mathematical Software";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/kalgebra.nix b/pkgs/desktops/kde-4.13/kdeedu/kalgebra.nix
new file mode 100644
index 000000000000..3675c3a225f4
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/kalgebra.nix
@@ -0,0 +1,8 @@
+{ kde, kdelibs, libkdeedu, analitza }:
+kde {
+  buildInputs = [ kdelibs libkdeedu analitza ];
+
+  meta = {
+    description = "2D and 3D Graph Calculator";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/kalzium.nix b/pkgs/desktops/kde-4.13/kdeedu/kalzium.nix
new file mode 100644
index 000000000000..09de79ce1c05
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/kalzium.nix
@@ -0,0 +1,13 @@
+{ kde, kdelibs, facile, ocaml, eigen, openbabel, avogadro, pkgconfig }:
+kde {
+
+# TODO: chemical mime data
+
+  buildInputs = [ kdelibs facile ocaml eigen openbabel avogadro ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  meta = {
+    description = "Periodic Table of Elements";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/kanagram.nix b/pkgs/desktops/kde-4.13/kdeedu/kanagram.nix
new file mode 100644
index 000000000000..8759c96d78c4
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/kanagram.nix
@@ -0,0 +1,8 @@
+{ kde, kdelibs, libkdeedu }:
+kde {
+  buildInputs = [ kdelibs libkdeedu ];
+
+  meta = {
+    description = "Letter Order Game";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/kbruch.nix b/pkgs/desktops/kde-4.13/kdeedu/kbruch.nix
new file mode 100644
index 000000000000..dc50f1e85a37
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/kbruch.nix
@@ -0,0 +1,8 @@
+{ kde, kdelibs }:
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "Practice Fractions";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/kgeography.nix b/pkgs/desktops/kde-4.13/kdeedu/kgeography.nix
new file mode 100644
index 000000000000..bd8d27c8d6e2
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/kgeography.nix
@@ -0,0 +1,8 @@
+{ kde, kdelibs }:
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "Geography Trainer";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/khangman.nix b/pkgs/desktops/kde-4.13/kdeedu/khangman.nix
new file mode 100644
index 000000000000..997b50e906a2
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/khangman.nix
@@ -0,0 +1,8 @@
+{ kde, kdelibs, libkdeedu }:
+kde {
+  buildInputs = [ kdelibs libkdeedu ];
+
+  meta = {
+    description = "KDE hangman game";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/kig.nix b/pkgs/desktops/kde-4.13/kdeedu/kig.nix
new file mode 100644
index 000000000000..37906c32bcb2
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/kig.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs, boost, python}:
+kde {
+  buildInputs = [ kdelibs boost python ];
+
+  cmakeFlags = "-DKIG_ENABLE_PYTHON_SCRIPTING=1";
+  meta = {
+    description = "KDE Interactive Geometry";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/kiten.nix b/pkgs/desktops/kde-4.13/kdeedu/kiten.nix
new file mode 100644
index 000000000000..939b7a9f77a2
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/kiten.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "Japanese Reference/Study Tool";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/klettres.nix b/pkgs/desktops/kde-4.13/kdeedu/klettres.nix
new file mode 100644
index 000000000000..7a0fa83078e3
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/klettres.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "A KDE alphabet tutorial";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/kmplot.nix b/pkgs/desktops/kde-4.13/kdeedu/kmplot.nix
new file mode 100644
index 000000000000..fc7b0578c27b
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/kmplot.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "A KDE mathematical function plotter";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/kqtquickcharts.nix b/pkgs/desktops/kde-4.13/kdeedu/kqtquickcharts.nix
new file mode 100644
index 000000000000..04925c75e6f7
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/kqtquickcharts.nix
@@ -0,0 +1,8 @@
+{ kde, kdelibs, libkdeedu }:
+kde {
+  buildInputs = [ kdelibs libkdeedu ];
+
+  meta = {
+    description = "KDE Qt Quick Charts";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/kstars.nix b/pkgs/desktops/kde-4.13/kdeedu/kstars.nix
new file mode 100644
index 000000000000..0832dc2121e2
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/kstars.nix
@@ -0,0 +1,14 @@
+{ kde, kdelibs, eigen, xplanet, indilib, pkgconfig }:
+
+kde {
+
+# TODO: wcslib, astrometry
+
+  buildInputs = [ kdelibs eigen xplanet indilib ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  meta = {
+    description = "A KDE graphical desktop planetarium";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/ktouch.nix b/pkgs/desktops/kde-4.13/kdeedu/ktouch.nix
new file mode 100644
index 000000000000..9e606adde336
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/ktouch.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs, libxkbfile }:
+
+kde {
+  buildInputs = [ kdelibs libxkbfile ];
+
+  meta = {
+    description = "Touch Typing Tutor";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/kturtle.nix b/pkgs/desktops/kde-4.13/kdeedu/kturtle.nix
new file mode 100644
index 000000000000..1e1922b1410d
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/kturtle.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "Educational Programming Environment";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/kwordquiz.nix b/pkgs/desktops/kde-4.13/kdeedu/kwordquiz.nix
new file mode 100644
index 000000000000..1b33ba2e469f
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/kwordquiz.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs, libkdeedu }:
+
+kde {
+  buildInputs = [ kdelibs libkdeedu ];
+
+  meta = {
+    description = "Flash Card Trainer";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/libkdeedu.nix b/pkgs/desktops/kde-4.13/kdeedu/libkdeedu.nix
new file mode 100644
index 000000000000..def6c85fefe2
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/libkdeedu.nix
@@ -0,0 +1,8 @@
+{ kde, kdelibs }:
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "Libraries used by KDE Education applications";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/marble.nix b/pkgs/desktops/kde-4.13/kdeedu/marble.nix
new file mode 100644
index 000000000000..2dc07d14a0d9
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/marble.nix
@@ -0,0 +1,12 @@
+{ kde, kdelibs, gpsd }:
+
+kde {
+
+# TODO: package QextSerialPort, libshp(shapelib), QtMobility, QtLocation, libwlocate, quazip
+
+  buildInputs = [ kdelibs gpsd ];
+
+  meta = {
+    description = "Marble Virtual Globe";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/pairs.nix b/pkgs/desktops/kde-4.13/kdeedu/pairs.nix
new file mode 100644
index 000000000000..36c4aba9604b
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/pairs.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "A memory and pairs game";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/parley.nix b/pkgs/desktops/kde-4.13/kdeedu/parley.nix
new file mode 100644
index 000000000000..f9f86dde150d
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/parley.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs, libkdeedu, attica }:
+
+kde {
+  buildInputs = [ kdelibs libkdeedu attica ];
+
+  meta = {
+    description = "Vocabulary Trainer";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/rocs.nix b/pkgs/desktops/kde-4.13/kdeedu/rocs.nix
new file mode 100644
index 000000000000..ce30d11fda31
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/rocs.nix
@@ -0,0 +1,14 @@
+{ kde, kdelibs, boost, grantlee }:
+
+kde {
+  buildInputs = [ kdelibs (boost.override { enableExceptions = true; }) grantlee ];
+
+  NIX_CFLAGS_COMPILE = "-fexceptions";
+
+  meta = {
+    description = "A KDE graph theory viewer";
+    kde = {
+      name = "rocs";
+    };
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeedu/step.nix b/pkgs/desktops/kde-4.13/kdeedu/step.nix
new file mode 100644
index 000000000000..95e991e84815
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeedu/step.nix
@@ -0,0 +1,12 @@
+{ kde, kdelibs, gsl, libqalculate, eigen2, pkgconfig }:
+
+kde {
+
+  buildInputs = [ kdelibs gsl libqalculate eigen2 ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  meta = {
+    description = "A KDE interactive physical simulator";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/bomber.nix b/pkgs/desktops/kde-4.13/kdegames/bomber.nix
new file mode 100644
index 000000000000..026227910f21
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/bomber.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a single player arcade game. The player is invading various cities in a plane that is decreasing in height";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/bovo.nix b/pkgs/desktops/kde-4.13/kdegames/bovo.nix
new file mode 100644
index 000000000000..b0e7d99c589f
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/bovo.nix
@@ -0,0 +1,8 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a Gomoku (from Japanese 五目並べ - lit. \"five points\") like game for two players, where the opponents alternate in placing their respective pictogram on the game board";
+  };
+
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/granatier.nix b/pkgs/desktops/kde-4.13/kdegames/granatier.nix
new file mode 100644
index 000000000000..9f1ab0053099
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/granatier.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a clone of the classic Bomberman game, inspired by the work of the Clanbomber clone";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/kajongg.nix b/pkgs/desktops/kde-4.13/kdegames/kajongg.nix
new file mode 100644
index 000000000000..9a6f5e836955
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/kajongg.nix
@@ -0,0 +1,13 @@
+{ kde, kdelibs, libkdegames, pythonPackages, sqlite,  pykde4 }:
+kde rec {
+
+  buildInputs = [ kdelibs libkdegames pythonPackages.python pythonPackages.wrapPython sqlite ] ++ pythonPath;
+
+  pythonPath = [ pythonPackages.twisted pykde4 ];
+
+  postInstall = "wrapPythonPrograms";
+
+  meta = {
+    description = "an ancient Chinese board game for 4 players";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/kapman.nix b/pkgs/desktops/kde-4.13/kdegames/kapman.nix
new file mode 100644
index 000000000000..f10e099da3cc
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/kapman.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a clone of the well known game Pac-Man";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/katomic.nix b/pkgs/desktops/kde-4.13/kdegames/katomic.nix
new file mode 100644
index 000000000000..a9936c04f0ea
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/katomic.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a fun and educational puzzle game built around molecular geometry";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/kblackbox.nix b/pkgs/desktops/kde-4.13/kdegames/kblackbox.nix
new file mode 100644
index 000000000000..27eeff2f65bb
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/kblackbox.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a game of hide and seek played on an grid of boxes, where the player shoots rays into the grid to deduce the positions of hidden objects";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/kblocks.nix b/pkgs/desktops/kde-4.13/kdegames/kblocks.nix
new file mode 100644
index 000000000000..98cf068de09a
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/kblocks.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a classic single player falling blocks puzzle game";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/kbounce.nix b/pkgs/desktops/kde-4.13/kdegames/kbounce.nix
new file mode 100644
index 000000000000..77fa0db63529
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/kbounce.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a single player arcade game with the elements of puzzle";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/kbreakout.nix b/pkgs/desktops/kde-4.13/kdegames/kbreakout.nix
new file mode 100644
index 000000000000..3a484d919bbb
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/kbreakout.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a Breakout-like game. Its object is to destroy as many bricks as possible without losing the ball";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/kdiamond.nix b/pkgs/desktops/kde-4.13/kdegames/kdiamond.nix
new file mode 100644
index 000000000000..06dfcee5ac39
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/kdiamond.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a single player puzzle game. The object of the game is to build lines of three similar diamonds";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/kfourinline.nix b/pkgs/desktops/kde-4.13/kdegames/kfourinline.nix
new file mode 100644
index 000000000000..11b8838e7082
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/kfourinline.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a board game for two players based on the Connect-Four game";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/kgoldrunner.nix b/pkgs/desktops/kde-4.13/kdegames/kgoldrunner.nix
new file mode 100644
index 000000000000..6217c47a8065
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/kgoldrunner.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "an action game where the hero runs through a maze, climbs stairs, dig holes and dodges enemies in order to collect all the gold nuggets and escape to the next level";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/kigo.nix b/pkgs/desktops/kde-4.13/kdegames/kigo.nix
new file mode 100644
index 000000000000..32eee67cc1e0
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/kigo.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "an open-source implementation of the popular Go game";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/killbots.nix b/pkgs/desktops/kde-4.13/kdegames/killbots.nix
new file mode 100644
index 000000000000..d9c1472495e7
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/killbots.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a simple game of evading killer robots";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/kiriki.nix b/pkgs/desktops/kde-4.13/kdegames/kiriki.nix
new file mode 100644
index 000000000000..72f7ab67501b
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/kiriki.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "an addictive and fun dice game, designed to be played by as many as six players";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/kjumpingcube.nix b/pkgs/desktops/kde-4.13/kdegames/kjumpingcube.nix
new file mode 100644
index 000000000000..a6d22cff51c3
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/kjumpingcube.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a simple dice driven tactical game";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/klickety.nix b/pkgs/desktops/kde-4.13/kdegames/klickety.nix
new file mode 100644
index 000000000000..b592bc40641f
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/klickety.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a puzzle game where the player removes groups of colored marbles to clear the board";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/klines.nix b/pkgs/desktops/kde-4.13/kdegames/klines.nix
new file mode 100644
index 000000000000..90952fe91c07
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/klines.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a simple but highly addictive one player game. The player has to move the colored balls around the game board, gathering them into the lines of the same color by five";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/kmahjongg.nix b/pkgs/desktops/kde-4.13/kdegames/kmahjongg.nix
new file mode 100644
index 000000000000..946b531ff127
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/kmahjongg.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames, libkmahjongg }:
+kde {
+  buildInputs = [ kdelibs libkdegames libkmahjongg ];
+  meta = {
+    description = "the tiles are scrambled and staked on top of each other to resemble a certain shape. The player is then expected to remove all the tiles off the game board by locating each tile's matching pair";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/kmines.nix b/pkgs/desktops/kde-4.13/kdegames/kmines.nix
new file mode 100644
index 000000000000..538454e95984
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/kmines.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a classic Minesweeper game";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/knavalbattle.nix b/pkgs/desktops/kde-4.13/kdegames/knavalbattle.nix
new file mode 100644
index 000000000000..42ffd2fcb4d5
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/knavalbattle.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a Battle Ship game";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/knetwalk.nix b/pkgs/desktops/kde-4.13/kdegames/knetwalk.nix
new file mode 100644
index 000000000000..a16e578ce848
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/knetwalk.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a small game where you have to build up a computer network by rotating the wires to connect the terminals to the server";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/kolf.nix b/pkgs/desktops/kde-4.13/kdegames/kolf.nix
new file mode 100644
index 000000000000..78815ee57996
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/kolf.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a miniature golf game";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/kollision.nix b/pkgs/desktops/kde-4.13/kdegames/kollision.nix
new file mode 100644
index 000000000000..3147c7305ea0
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/kollision.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a simple ball dodging game";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/konquest.nix b/pkgs/desktops/kde-4.13/kdegames/konquest.nix
new file mode 100644
index 000000000000..53ddd64928cc
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/konquest.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "the KDE version of Gnu-Lactic Konquest";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/kpat.nix b/pkgs/desktops/kde-4.13/kdegames/kpat.nix
new file mode 100644
index 000000000000..f8d9bad36dc5
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/kpat.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a relaxing card sorting game";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/kreversi.nix b/pkgs/desktops/kde-4.13/kdegames/kreversi.nix
new file mode 100644
index 000000000000..2aed981428e1
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/kreversi.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a simple one player strategy game played against the computer. If a player's piece is captured by an opposing player, that piece is turned over to reveal the color of that player";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/kshisen.nix b/pkgs/desktops/kde-4.13/kdegames/kshisen.nix
new file mode 100644
index 000000000000..9c8880340388
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/kshisen.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames, libkmahjongg }:
+kde {
+  buildInputs = [ kdelibs libkdegames libkmahjongg ];
+  meta = {
+    description = "a solitaire-like game played using the standard set of Mahjong tiles";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/ksirk.nix b/pkgs/desktops/kde-4.13/kdegames/ksirk.nix
new file mode 100644
index 000000000000..767eb67971a8
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/ksirk.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames, qca2 }:
+kde {
+  buildInputs = [ kdelibs libkdegames qca2 ];
+  meta = {
+    description = "a computerized version of the well known strategic board game Risk";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/ksnakeduel.nix b/pkgs/desktops/kde-4.13/kdegames/ksnakeduel.nix
new file mode 100644
index 000000000000..ccf1fb551e9a
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/ksnakeduel.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a simple Tron-Clone";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/kspaceduel.nix b/pkgs/desktops/kde-4.13/kdegames/kspaceduel.nix
new file mode 100644
index 000000000000..5285f7916cad
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/kspaceduel.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "each of two possible players control a satellite spaceship orbiting the sun. As the game progresses players have to eliminate the opponent's spacecraft with bullets or mines";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/ksquares.nix b/pkgs/desktops/kde-4.13/kdegames/ksquares.nix
new file mode 100644
index 000000000000..a17be2da6325
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/ksquares.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a game modeled after the well known pen and paper based game of Dots and Boxes";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/ksudoku.nix b/pkgs/desktops/kde-4.13/kdegames/ksudoku.nix
new file mode 100644
index 000000000000..ea4e13a5e4f3
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/ksudoku.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a logic-based symbol placement puzzle";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/ktuberling.nix b/pkgs/desktops/kde-4.13/kdegames/ktuberling.nix
new file mode 100644
index 000000000000..1a6ba9d653c2
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/ktuberling.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a simple constructor game suitable for children and adults alike";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/kubrick.nix b/pkgs/desktops/kde-4.13/kdegames/kubrick.nix
new file mode 100644
index 000000000000..9bdc6879db4b
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/kubrick.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a game based on the Rubik's Cube™ puzzle";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/libkdegames.nix b/pkgs/desktops/kde-4.13/kdegames/libkdegames.nix
new file mode 100644
index 000000000000..3819dcdc9ae2
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/libkdegames.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, openal, libsndfile }:
+kde {
+  buildInputs = [ kdelibs openal libsndfile ];
+  meta = {
+    description = "KDE games library";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/libkmahjongg.nix b/pkgs/desktops/kde-4.13/kdegames/libkmahjongg.nix
new file mode 100644
index 000000000000..383b347dc330
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/libkmahjongg.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a library for KMahjongg game";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/lskat.nix b/pkgs/desktops/kde-4.13/kdegames/lskat.nix
new file mode 100644
index 000000000000..2a5050cd6676
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/lskat.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a fun and engaging card game for two players, where the second player is either live opponent, or a built in artificial intelligence";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/palapeli.nix b/pkgs/desktops/kde-4.13/kdegames/palapeli.nix
new file mode 100644
index 000000000000..010dbd5d6232
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/palapeli.nix
@@ -0,0 +1,11 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+
+# TODO: package qvoronoi
+
+  buildInputs = [ kdelibs libkdegames ];
+
+  meta = {
+    description = "a single-player jigsaw puzzle game";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegames/picmi.nix b/pkgs/desktops/kde-4.13/kdegames/picmi.nix
new file mode 100644
index 000000000000..165d7422f95b
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegames/picmi.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkdegames }:
+kde {
+  buildInputs = [ kdelibs libkdegames ];
+  meta = {
+    description = "a single player logic-based puzzle game";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegraphics/gwenview.nix b/pkgs/desktops/kde-4.13/kdegraphics/gwenview.nix
new file mode 100644
index 000000000000..46e24bd8b114
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegraphics/gwenview.nix
@@ -0,0 +1,15 @@
+{ kde, kdelibs, exiv2, kde_baseapps, libkipi, baloo
+, libjpeg, pkgconfig, kactivities, lcms2 }:
+
+kde {
+
+  buildInputs =
+    [ kdelibs exiv2 baloo kactivities kde_baseapps libkipi libjpeg lcms2 ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  meta = {
+    description = "Gwenview, the KDE image viewer";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegraphics/kamera.nix b/pkgs/desktops/kde-4.13/kdegraphics/kamera.nix
new file mode 100644
index 000000000000..70904b17c232
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegraphics/kamera.nix
@@ -0,0 +1,10 @@
+{ kde, kdelibs, libgphoto2 }:
+
+kde {
+  buildInputs = [ kdelibs libgphoto2 ];
+
+  meta = {
+    description = "KDE camera interface library";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegraphics/kcolorchooser.nix b/pkgs/desktops/kde-4.13/kdegraphics/kcolorchooser.nix
new file mode 100644
index 000000000000..58528cb186bb
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegraphics/kcolorchooser.nix
@@ -0,0 +1,10 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "A small utility to select a color";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegraphics/kdegraphics-mobipocket.nix b/pkgs/desktops/kde-4.13/kdegraphics/kdegraphics-mobipocket.nix
new file mode 100644
index 000000000000..2c2ba3796a2c
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegraphics/kdegraphics-mobipocket.nix
@@ -0,0 +1,10 @@
+{ kde, kdelibs, okular }:
+
+kde {
+  buildInputs = [ kdelibs okular ];
+
+  meta = {
+    description = "A collection of plugins to handle mobipocket files";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegraphics/kdegraphics-strigi-analyzer.nix b/pkgs/desktops/kde-4.13/kdegraphics/kdegraphics-strigi-analyzer.nix
new file mode 100644
index 000000000000..35af39aa611d
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegraphics/kdegraphics-strigi-analyzer.nix
@@ -0,0 +1,10 @@
+{ kde, kdelibs, libtiff }:
+
+kde {
+  buildInputs = [ kdelibs libtiff ];
+
+  meta = {
+    description = "Strigi analyzers for various graphics file formats";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegraphics/kdegraphics-thumbnailers.nix b/pkgs/desktops/kde-4.13/kdegraphics/kdegraphics-thumbnailers.nix
new file mode 100644
index 000000000000..18c6534eb5c9
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegraphics/kdegraphics-thumbnailers.nix
@@ -0,0 +1,13 @@
+{ kde, kdelibs, libkexiv2, libkdcraw, pkgconfig }:
+
+kde {
+
+  buildInputs = [ kdelibs libkexiv2 libkdcraw ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  meta = {
+    description = "Thumbnailers for various graphics file formats";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegraphics/kgamma.nix b/pkgs/desktops/kde-4.13/kdegraphics/kgamma.nix
new file mode 100644
index 000000000000..28d9252187e0
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegraphics/kgamma.nix
@@ -0,0 +1,10 @@
+{ kde, kdelibs, libXxf86vm }:
+
+kde {
+  buildInputs = [ kdelibs libXxf86vm ];
+
+  meta = {
+    description = "KDE monitor calibration tool";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegraphics/kolourpaint.nix b/pkgs/desktops/kde-4.13/kdegraphics/kolourpaint.nix
new file mode 100644
index 000000000000..5276ec09f462
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegraphics/kolourpaint.nix
@@ -0,0 +1,10 @@
+{ kde, kdelibs, qimageblitz }:
+
+kde {
+  buildInputs = [ kdelibs qimageblitz ];
+
+  meta = {
+    description = "KDE paint program";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegraphics/kruler.nix b/pkgs/desktops/kde-4.13/kdegraphics/kruler.nix
new file mode 100644
index 000000000000..c5c2c6e05d7c
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegraphics/kruler.nix
@@ -0,0 +1,10 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "KDE screen ruler";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegraphics/ksaneplugin.nix b/pkgs/desktops/kde-4.13/kdegraphics/ksaneplugin.nix
new file mode 100644
index 000000000000..1381ed7dd266
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegraphics/ksaneplugin.nix
@@ -0,0 +1,10 @@
+{ kde, kdelibs, libksane }:
+
+kde {
+  buildInputs = [ kdelibs libksane ];
+
+  meta = {
+    description = "A KScan plugin that implements the scanning through libksane";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegraphics/ksnapshot.nix b/pkgs/desktops/kde-4.13/kdegraphics/ksnapshot.nix
new file mode 100644
index 000000000000..f01a609e20de
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegraphics/ksnapshot.nix
@@ -0,0 +1,10 @@
+{ kde, kdelibs, libkipi }:
+
+kde {
+  buildInputs = [ kdelibs libkipi ];
+
+  meta = {
+    description = "KDE screenshot utility";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegraphics/libkdcraw.nix b/pkgs/desktops/kde-4.13/kdegraphics/libkdcraw.nix
new file mode 100644
index 000000000000..e7c01f98a8c8
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegraphics/libkdcraw.nix
@@ -0,0 +1,13 @@
+{ kde, kdelibs, pkgconfig, libraw, lcms2 }:
+
+kde {
+
+  buildInputs = [ kdelibs libraw lcms2 ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  meta = {
+    description = "Library for decoding RAW images";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegraphics/libkexiv2.nix b/pkgs/desktops/kde-4.13/kdegraphics/libkexiv2.nix
new file mode 100644
index 000000000000..096b0a6e957b
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegraphics/libkexiv2.nix
@@ -0,0 +1,10 @@
+{ kde, kdelibs, exiv2 }:
+
+kde {
+  buildInputs = [ kdelibs exiv2 ];
+
+  meta = {
+    description = "Exiv2 support library";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegraphics/libkipi.nix b/pkgs/desktops/kde-4.13/kdegraphics/libkipi.nix
new file mode 100644
index 000000000000..6b16265e7a3e
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegraphics/libkipi.nix
@@ -0,0 +1,10 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "Interface library to kipi-plugins";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegraphics/libksane.nix b/pkgs/desktops/kde-4.13/kdegraphics/libksane.nix
new file mode 100644
index 000000000000..b539eab38992
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegraphics/libksane.nix
@@ -0,0 +1,10 @@
+{ kde, kdelibs, saneBackends }:
+
+kde {
+  buildInputs = [ kdelibs saneBackends ];
+
+  meta = {
+    description = "An image scanning library that provides a QWidget that contains all the logic needed to interface a sacanner";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegraphics/okular.nix b/pkgs/desktops/kde-4.13/kdegraphics/okular.nix
new file mode 100644
index 000000000000..aca1691eace6
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegraphics/okular.nix
@@ -0,0 +1,17 @@
+{ chmlib, djvulibre, ebook_tools, kde, kdelibs, libspectre, popplerQt4, qca2
+, qimageblitz, libtiff, kactivities, pkgconfig, libkexiv2 }:
+
+kde {
+
+# TODO: package activeapp, qmobipocket
+
+  buildInputs = [ kdelibs chmlib djvulibre ebook_tools libspectre popplerQt4
+                  qca2 qimageblitz libtiff kactivities libkexiv2 ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  meta = {
+    description = "Okular, the KDE document viewer";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdegraphics/svgpart.nix b/pkgs/desktops/kde-4.13/kdegraphics/svgpart.nix
new file mode 100644
index 000000000000..a344cc4b4b46
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdegraphics/svgpart.nix
@@ -0,0 +1,10 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "SVG KPart";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdelibs/baloo-widgets.nix b/pkgs/desktops/kde-4.13/kdelibs/baloo-widgets.nix
new file mode 100644
index 000000000000..b71c7bd1b6e0
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdelibs/baloo-widgets.nix
@@ -0,0 +1,11 @@
+{ kde, kdelibs, baloo, kfilemetadata }:
+
+kde {
+
+  buildInputs = [ kdelibs baloo kfilemetadata ];
+
+  meta = {
+    description = "Baloo Widgets";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdelibs/baloo.nix b/pkgs/desktops/kde-4.13/kdelibs/baloo.nix
new file mode 100644
index 000000000000..641e82b1f329
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdelibs/baloo.nix
@@ -0,0 +1,18 @@
+{ kde, kdelibs, pkgconfig, kdepimlibs, xapian, kfilemetadata, qjson
+, akonadi, boost }:
+
+kde {
+
+# TODO: qmobipocket
+
+  buildInputs = [
+    kdelibs kdepimlibs xapian kfilemetadata qjson akonadi boost
+  ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  meta = {
+    description = "Baloo file searcher";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdelibs/kdelibs.nix b/pkgs/desktops/kde-4.13/kdelibs/kdelibs.nix
new file mode 100644
index 000000000000..396adf9ba752
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdelibs/kdelibs.nix
@@ -0,0 +1,46 @@
+{ kde, gcc, cmake, perl
+, qt4, bzip2, fam, shared_mime_info, giflib, jasper, strigi
+, openexr, avahi, kerberos, shared_desktop_ontologies, libXScrnSaver
+, automoc4, soprano, qca2, attica, enchant, libdbusmenu_qt, grantlee
+, docbook_xml_dtd_42, docbook_xsl, polkit_qt_1, acl, attr, libXtst
+, udev, herqq, phonon, libjpeg, xz, ilmbase, libxslt
+, pkgconfig
+}:
+
+kde {
+
+# TODO: media-player-info
+
+  buildInputs =
+    [ pkgconfig attica avahi bzip2 enchant fam giflib grantlee herqq
+      libdbusmenu_qt libXScrnSaver polkit_qt_1 qca2 acl jasper libxslt
+      shared_desktop_ontologies xz udev libjpeg kerberos openexr
+      libXtst attr
+    ];
+
+  NIX_CFLAGS_COMPILE = "-I${ilmbase}/include/OpenEXR";
+
+  propagatedBuildInputs = [ qt4 soprano phonon strigi ];
+
+  propagatedNativeBuildInputs = [ automoc4 cmake perl shared_mime_info ];
+
+  # TODO: make sonnet plugins (dictionaries) really work.
+  # There are a few hardcoded paths.
+  # Split plugins from libs?
+
+  patches = [ ../files/polkit-install.patch ];
+
+  cmakeFlags = [
+    "-DDOCBOOKXML_CURRENTDTD_DIR=${docbook_xml_dtd_42}/xml/dtd/docbook"
+    "-DDOCBOOKXSL_DIR=${docbook_xsl}/xml/xsl/docbook"
+    "-DHUPNP_ENABLED=ON"
+    "-DWITH_SOLID_UDISKS2=ON"
+  ];
+
+  passthru.wantsUdisks2 = true;
+
+  meta = {
+    description = "KDE libraries";
+    license = "LGPL";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdelibs/kfilemetadata.nix b/pkgs/desktops/kde-4.13/kdelibs/kfilemetadata.nix
new file mode 100644
index 000000000000..740d08b571ae
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdelibs/kfilemetadata.nix
@@ -0,0 +1,11 @@
+{ kde, kdelibs }:
+
+kde {
+
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "KDE file metadata something";
+    license = "GPLv2";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdemultimedia/audiocd-kio.nix b/pkgs/desktops/kde-4.13/kdemultimedia/audiocd-kio.nix
new file mode 100644
index 000000000000..4c56e7529dd7
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdemultimedia/audiocd-kio.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libkcompactdisc, cdparanoia, libkcddb, libvorbis, flac, lame }:
+kde {
+  buildInputs = [ kdelibs libkcompactdisc cdparanoia libkcddb libvorbis flac lame ];
+  meta = {
+    description = "transparent audio CD access for applications using the KDE Platform";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdemultimedia/dragon.nix b/pkgs/desktops/kde-4.13/kdemultimedia/dragon.nix
new file mode 100644
index 000000000000..006300742ecd
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdemultimedia/dragon.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs }:
+kde {
+  buildInputs = [ kdelibs ];
+  meta = {
+    description = "a multimedia player with the focus on simplicity";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdemultimedia/ffmpegthumbs.nix b/pkgs/desktops/kde-4.13/kdemultimedia/ffmpegthumbs.nix
new file mode 100644
index 000000000000..45f6c9abcb66
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdemultimedia/ffmpegthumbs.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, ffmpeg }:
+kde {
+  buildInputs = [ kdelibs ffmpeg ];
+  meta = {
+    description = "a video thumbnail generator for KDE file managers like Dolphin and Konqueror";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdemultimedia/juk.nix b/pkgs/desktops/kde-4.13/kdemultimedia/juk.nix
new file mode 100644
index 000000000000..5d7b1db224ea
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdemultimedia/juk.nix
@@ -0,0 +1,10 @@
+{ kde, kdelibs, taglib, libtunepimp }:
+kde {
+
+# TODO: opusfile
+
+  buildInputs = [ kdelibs taglib libtunepimp ];
+  meta = {
+    description = "an audio jukebox application";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdemultimedia/kmix.nix b/pkgs/desktops/kde-4.13/kdemultimedia/kmix.nix
new file mode 100644
index 000000000000..1dd8108166f2
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdemultimedia/kmix.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libcanberra, pulseaudio }:
+kde {
+  buildInputs = [ kdelibs libcanberra pulseaudio ];
+  meta = {
+    description = "sound mixer, an application to allow you to change the volume of your sound card";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdemultimedia/kscd.nix b/pkgs/desktops/kde-4.13/kdemultimedia/kscd.nix
new file mode 100644
index 000000000000..e99ae53935b9
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdemultimedia/kscd.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs, libmusicbrainz }:
+kde {
+  buildInputs = [ kdelibs libmusicbrainz ];
+  meta = {
+    description = "KDE CD player";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdemultimedia/libkcddb.nix b/pkgs/desktops/kde-4.13/kdemultimedia/libkcddb.nix
new file mode 100644
index 000000000000..720b01d1861e
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdemultimedia/libkcddb.nix
@@ -0,0 +1,8 @@
+{ kde, kdelibs }:
+kde {
+#todo: libmusicbrainz5
+  buildInputs = [ kdelibs ];
+  meta = {
+    description = "a library used to retrieve audio CD meta data from the internet";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdemultimedia/libkcompactdisc.nix b/pkgs/desktops/kde-4.13/kdemultimedia/libkcompactdisc.nix
new file mode 100644
index 000000000000..6ed08af89f33
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdemultimedia/libkcompactdisc.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs }:
+kde {
+  buildInputs = [ kdelibs ];
+  meta = {
+    description = "KDE library for playing & ripping CDs";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdemultimedia/mplayerthumbs.nix b/pkgs/desktops/kde-4.13/kdemultimedia/mplayerthumbs.nix
new file mode 100644
index 000000000000..c88ebcc2a5a3
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdemultimedia/mplayerthumbs.nix
@@ -0,0 +1,7 @@
+{ kde, kdelibs }:
+kde {
+  buildInputs = [ kdelibs ];
+  meta = {
+    description = "a video thumbnail generator for KDE";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdenetwork/kdenetwork-filesharing.nix b/pkgs/desktops/kde-4.13/kdenetwork/kdenetwork-filesharing.nix
new file mode 100644
index 000000000000..0330511a258b
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdenetwork/kdenetwork-filesharing.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "KDE properties dialog plugin to share a directory with the local network";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdenetwork/kdenetwork-strigi-analyzers.nix b/pkgs/desktops/kde-4.13/kdenetwork/kdenetwork-strigi-analyzers.nix
new file mode 100644
index 000000000000..e838d84fc5eb
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdenetwork/kdenetwork-strigi-analyzers.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs, boost }:
+
+kde {
+  buildInputs = [ kdelibs boost ];
+
+  meta = {
+    description = "Strigi analyzers for various network protocols";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdenetwork/kget.nix b/pkgs/desktops/kde-4.13/kdenetwork/kget.nix
new file mode 100644
index 000000000000..2cc3387650e1
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdenetwork/kget.nix
@@ -0,0 +1,20 @@
+{ kde, kdelibs, libktorrent, kde_workspace, sqlite, boost
+, kde_baseapps, libmms, qca2, baloo, baloo_widgets
+, pkgconfig }:
+
+kde {
+
+# TODO: QGpgME
+
+  buildInputs =
+    [ kdelibs libktorrent baloo baloo_widgets sqlite qca2
+      libmms kde_baseapps kde_workspace boost ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  KDEDIRS = libktorrent;
+
+  meta = {
+    description = "KDE download manager";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdenetwork/kopete.nix b/pkgs/desktops/kde-4.13/kdenetwork/kopete.nix
new file mode 100644
index 000000000000..7d8aec21ce6c
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdenetwork/kopete.nix
@@ -0,0 +1,26 @@
+{ kde, kdelibs, libmsn, libotr, kdepimlibs, qimageblitz, libktorrent,
+  jasper, libidn, mediastreamer, pkgconfig, libxslt, giflib,
+  libgadu, boost, qca2, sqlite, jsoncpp,
+  ortp, srtp, libv4l }:
+
+kde {
+
+# TODO: libmeanwhile, xmms, jsoncpp(not found), kleopatra(from kdepim but doesn't install headers?),
+
+  buildInputs = [
+    kdelibs qca2 mediastreamer libgadu jsoncpp
+    kdepimlibs qimageblitz sqlite jasper libotr libmsn giflib
+    libidn libxslt boost
+    ortp srtp libv4l
+  ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  KDEDIRS = libktorrent;
+
+  cmakeFlags = [ "-DBUILD_skypebuttons=TRUE" ];
+
+  meta = {
+    description = "A KDE multi-protocol IM client";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdenetwork/kppp.nix b/pkgs/desktops/kde-4.13/kdenetwork/kppp.nix
new file mode 100644
index 000000000000..4c6bd65769f7
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdenetwork/kppp.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "PPP(Dial-Up) client tool";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdenetwork/krdc.nix b/pkgs/desktops/kde-4.13/kdenetwork/krdc.nix
new file mode 100644
index 000000000000..80557e827fe0
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdenetwork/krdc.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs, libvncserver, freerdp, telepathy_qt }:
+
+kde {
+  buildInputs = [ kdelibs libvncserver freerdp telepathy_qt ];
+
+  meta = {
+    description = "KDE remote desktop client";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdenetwork/krfb.nix b/pkgs/desktops/kde-4.13/kdenetwork/krfb.nix
new file mode 100644
index 000000000000..cb4857965a34
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdenetwork/krfb.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs, libvncserver, libXdamage, libXtst, libjpeg, telepathy_qt }:
+
+kde {
+  buildInputs = [ kdelibs libvncserver libXdamage libXtst libjpeg telepathy_qt ];
+
+  meta = {
+    description = "KDE desktop sharing";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdenetwork/zeroconf-ioslave.nix b/pkgs/desktops/kde-4.13/kdenetwork/zeroconf-ioslave.nix
new file mode 100644
index 000000000000..f65960cc337b
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdenetwork/zeroconf-ioslave.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "KDE tool that monitors the network for DNS-SD services";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdepim-runtime.nix b/pkgs/desktops/kde-4.13/kdepim-runtime.nix
new file mode 100644
index 000000000000..d92e22548206
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdepim-runtime.nix
@@ -0,0 +1,16 @@
+{ kde, libxslt, boost, kdepimlibs, akonadi, shared_desktop_ontologies }:
+
+kde {
+
+# TODO: libkgapi(2), LibKFbAPI,libkolab, libkolabxml
+
+  buildInputs = [
+    kdepimlibs akonadi boost shared_desktop_ontologies
+    libxslt
+  ];
+
+  meta = {
+    description = "KDE PIM runtime";
+    license = "GPL";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdepim.nix b/pkgs/desktops/kde-4.13/kdepim.nix
new file mode 100644
index 000000000000..17d9b051d7e6
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdepim.nix
@@ -0,0 +1,28 @@
+{ kde, boost, gpgme, libassuan, libxslt, kdepimlibs, kdepim_runtime
+, akonadi, shared_desktop_ontologies, cyrus_sasl, grantlee, prison
+, baloo_widgets, kactivities, libXScrnSaver, qjson
+, pkgconfig }:
+
+kde {
+
+# TODO: LinkGrammar
+
+  buildInputs =
+    [ kdepimlibs boost shared_desktop_ontologies akonadi baloo_widgets
+      libxslt cyrus_sasl gpgme libassuan grantlee prison kactivities
+      libXScrnSaver qjson
+    ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  passthru.propagatedUserEnvPackages = [ akonadi kdepimlibs kdepim_runtime ];
+
+  meta = {
+    description = "KDE PIM tools";
+    longDescription = ''
+      Contains various personal information management tools for KDE, such as an organizer.
+    '';
+    license = "GPL";
+    homepage = http://pim.kde.org;
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdepimlibs.nix b/pkgs/desktops/kde-4.13/kdepimlibs.nix
new file mode 100644
index 000000000000..3df4b84bd5af
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdepimlibs.nix
@@ -0,0 +1,19 @@
+{ kde, pkgconfig, boost, cyrus_sasl, gpgme, libical, openldap, prison
+, kdelibs, akonadi, libxslt
+, shared_desktop_ontologies, qjson }:
+
+kde {
+  nativeBuildInputs = [ pkgconfig ];
+
+  buildInputs =
+    [ boost gpgme libical libxslt qjson prison
+      openldap cyrus_sasl akonadi shared_desktop_ontologies
+    ];
+
+  propagatedBuildInputs = [ kdelibs ];
+
+  meta = {
+    description = "KDE PIM libraries";
+    license = "LGPL";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeplasma-addons.nix b/pkgs/desktops/kde-4.13/kdeplasma-addons.nix
new file mode 100644
index 000000000000..135ca767cbb8
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeplasma-addons.nix
@@ -0,0 +1,23 @@
+{ kde, kdelibs, marble, shared_desktop_ontologies, pkgconfig
+, boost, eigen2, kde_workspace, attica, qca2, qimageblitz
+, kdepimlibs, libkexiv2, libqalculate, libXtst, libdbusmenu_qt
+, qjson, qoauth, ibus }:
+
+kde {
+
+# TODO: qwt, scim, ibus
+
+  KDEDIRS=marble;
+
+  buildInputs = [ kdelibs boost kde_workspace kdepimlibs attica qjson qoauth
+                  eigen2 qca2 libXtst qimageblitz libqalculate ibus
+                  shared_desktop_ontologies marble libkexiv2 libdbusmenu_qt
+  ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  meta = {
+    description = "KDE Plasma Addons";
+    license = "GPL";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdesdk/cervisia.nix b/pkgs/desktops/kde-4.13/kdesdk/cervisia.nix
new file mode 100644
index 000000000000..1dabe46cd429
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdesdk/cervisia.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "A KDE CVS frontend";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdesdk/dolphin-plugins.nix b/pkgs/desktops/kde-4.13/kdesdk/dolphin-plugins.nix
new file mode 100644
index 000000000000..ad8132a850e5
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdesdk/dolphin-plugins.nix
@@ -0,0 +1,11 @@
+{ kde, kdelibs, kde_baseapps }:
+
+kde {
+
+  # Needs kdebase for libkonq
+  buildInputs = [ kdelibs kde_baseapps ];
+
+  meta = {
+    description = "Svn, mercurial, git and bazaar plugins for dolphin";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdesdk/kapptemplate.nix b/pkgs/desktops/kde-4.13/kdesdk/kapptemplate.nix
new file mode 100644
index 000000000000..391536248dd3
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdesdk/kapptemplate.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "A KDE 4 project template generator";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdesdk/kcachegrind.nix b/pkgs/desktops/kde-4.13/kdesdk/kcachegrind.nix
new file mode 100644
index 000000000000..65d410cca48d
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdesdk/kcachegrind.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "KDE Frontend for Callgrind/Cachegrind";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdesdk/kde-dev-scripts.nix b/pkgs/desktops/kde-4.13/kdesdk/kde-dev-scripts.nix
new file mode 100644
index 000000000000..df81145e5d60
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdesdk/kde-dev-scripts.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "Various scripts to ease KDE development";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdesdk/kde-dev-utils.nix b/pkgs/desktops/kde-4.13/kdesdk/kde-dev-utils.nix
new file mode 100644
index 000000000000..215c0a3c613a
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdesdk/kde-dev-utils.nix
@@ -0,0 +1,11 @@
+{ kde, kdelibs, gcc, libtool }:
+
+kde {
+  buildInputs = [ kdelibs libtool ];
+
+  preConfigure = "export CMAKE_PREFIX_PATH=$CMAKE_PREFIX_PATH:${gcc}:${gcc.gcc}";
+
+  meta = {
+    description = "various KDE development utilities";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdesdk/kdesdk-kioslaves.nix b/pkgs/desktops/kde-4.13/kdesdk/kdesdk-kioslaves.nix
new file mode 100644
index 000000000000..98bbce35a97c
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdesdk/kdesdk-kioslaves.nix
@@ -0,0 +1,12 @@
+{ kde, kdelibs, subversionClient, apr, aprutil,perl }:
+
+kde {
+
+  buildInputs = [ kdelibs subversionClient apr aprutil perl ];
+
+  cmakeFlags = [ "-DBUILD_perldoc=ON" ];
+
+  meta = {
+    description = "Subversion and perldoc kioslaves";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdesdk/kdesdk-strigi-analyzers.nix b/pkgs/desktops/kde-4.13/kdesdk/kdesdk-strigi-analyzers.nix
new file mode 100644
index 000000000000..4d579b88ba8a
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdesdk/kdesdk-strigi-analyzers.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "Strigi analyzers for diff, po and ts";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdesdk/kdesdk-thumbnailers.nix b/pkgs/desktops/kde-4.13/kdesdk/kdesdk-thumbnailers.nix
new file mode 100644
index 000000000000..d707fe9038fe
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdesdk/kdesdk-thumbnailers.nix
@@ -0,0 +1,10 @@
+{ kde, kdelibs, gettext }:
+
+kde {
+
+  buildInputs = [ kdelibs gettext ];
+
+  meta = {
+    description = "PO file format thumbnailer";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdesdk/kompare.nix b/pkgs/desktops/kde-4.13/kdesdk/kompare.nix
new file mode 100644
index 000000000000..644c7c48dc97
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdesdk/kompare.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs, libkomparediff2 }:
+
+kde {
+  buildInputs = [ kdelibs libkomparediff2 ];
+
+  meta = {
+    description = "A program to view the differences between files and optionally generate a diff";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdesdk/libkomparediff2.nix b/pkgs/desktops/kde-4.13/kdesdk/libkomparediff2.nix
new file mode 100644
index 000000000000..5933682c70a0
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdesdk/libkomparediff2.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "A library to compare files and strings";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdesdk/lokalize.nix b/pkgs/desktops/kde-4.13/kdesdk/lokalize.nix
new file mode 100644
index 000000000000..1565426eb1fc
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdesdk/lokalize.nix
@@ -0,0 +1,13 @@
+{ kde, kdelibs, hunspell }:
+
+kde {
+  buildInputs = [ kdelibs hunspell ];
+
+  meta = {
+    description = "KDE 4 Computer-aided translation system";
+    longDescription = ''
+      Computer-aided translation system.
+      Do not translate what had already been translated.
+    '';
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdesdk/okteta.nix b/pkgs/desktops/kde-4.13/kdesdk/okteta.nix
new file mode 100644
index 000000000000..058636596ad8
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdesdk/okteta.nix
@@ -0,0 +1,13 @@
+{ kde, kdelibs, qca2 }:
+
+kde {
+  buildInputs = [ kdelibs qca2 ];
+
+# TODO: Look what does -DBUILD_mobile add
+
+  enableParallelBuilding = false;
+
+  meta = {
+    description = "KDE byte editor";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdesdk/poxml.nix b/pkgs/desktops/kde-4.13/kdesdk/poxml.nix
new file mode 100644
index 000000000000..6e46c3e3ab4f
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdesdk/poxml.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs, antlr, gettext }:
+
+kde {
+  buildInputs = [ kdelibs antlr gettext ];
+
+  meta = {
+    description = "Po<->xml tools";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdesdk/umbrello.nix b/pkgs/desktops/kde-4.13/kdesdk/umbrello.nix
new file mode 100644
index 000000000000..e83a2d9a901b
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdesdk/umbrello.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs, libxml2, libxslt, boost }:
+
+kde {
+  buildInputs = [ kdelibs libxml2 libxslt boost ];
+
+  meta = {
+    description = "Umbrello UML modeller";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdetoys/amor.nix b/pkgs/desktops/kde-4.13/kdetoys/amor.nix
new file mode 100644
index 000000000000..936d63d544a9
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdetoys/amor.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "KDE creature for your desktop";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdetoys/kteatime.nix b/pkgs/desktops/kde-4.13/kdetoys/kteatime.nix
new file mode 100644
index 000000000000..dacf54def4b0
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdetoys/kteatime.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "KDE utility for making a fine cup of tea";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdetoys/ktux.nix b/pkgs/desktops/kde-4.13/kdetoys/ktux.nix
new file mode 100644
index 000000000000..108f9be7c722
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdetoys/ktux.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs, kde_workspace }:
+
+kde {
+  buildInputs = [ kdelibs kde_workspace ];
+
+  meta = {
+    description = "Tux Screen Saver";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeutils/ark.nix b/pkgs/desktops/kde-4.13/kdeutils/ark.nix
new file mode 100644
index 000000000000..99844b909fd7
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeutils/ark.nix
@@ -0,0 +1,17 @@
+{ makeWrapper, kde, kdelibs, libarchive, bzip2, kde_baseapps, lzma, qjson
+, unzip }:
+
+kde {
+  buildInputs = [
+    makeWrapper kdelibs kde_baseapps libarchive bzip2 lzma qjson
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/ark \
+      --prefix PATH ":" "${unzip}/bin"
+  '';
+
+  meta = {
+    description = "KDE Archiving Tool";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeutils/filelight.nix b/pkgs/desktops/kde-4.13/kdeutils/filelight.nix
new file mode 100644
index 000000000000..25ecabed27ce
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeutils/filelight.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "Tool to visualise file and directory sizes";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeutils/kcalc.nix b/pkgs/desktops/kde-4.13/kdeutils/kcalc.nix
new file mode 100644
index 000000000000..08b202e8f0e8
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeutils/kcalc.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs, gmp }:
+
+kde {
+  buildInputs = [ kdelibs gmp ];
+
+  meta = {
+    description = "KDE Calculator";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeutils/kcharselect.nix b/pkgs/desktops/kde-4.13/kdeutils/kcharselect.nix
new file mode 100644
index 000000000000..d4c9c06f483d
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeutils/kcharselect.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "KDE character selection utility";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeutils/kdf.nix b/pkgs/desktops/kde-4.13/kdeutils/kdf.nix
new file mode 100644
index 000000000000..3f9da58d0a62
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeutils/kdf.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "KDE free disk space utility";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeutils/kfloppy.nix b/pkgs/desktops/kde-4.13/kdeutils/kfloppy.nix
new file mode 100644
index 000000000000..2434a4fa671f
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeutils/kfloppy.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "Floppy disk formatting utility";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeutils/kgpg.nix b/pkgs/desktops/kde-4.13/kdeutils/kgpg.nix
new file mode 100644
index 000000000000..3ff1a286ae58
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeutils/kgpg.nix
@@ -0,0 +1,10 @@
+{ kde, kdelibs, kdepimlibs, boost }:
+
+kde {
+
+  buildInputs = [ kdelibs kdepimlibs boost ];
+
+  meta = {
+    description = "Simple KDE GUI for GPG";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeutils/kremotecontrol.nix b/pkgs/desktops/kde-4.13/kdeutils/kremotecontrol.nix
new file mode 100644
index 000000000000..70311a789f99
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeutils/kremotecontrol.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs, libXtst }:
+
+kde {
+  buildInputs = [ kdelibs libXtst ];
+
+  meta = {
+    description = "KDE remote control";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeutils/ktimer.nix b/pkgs/desktops/kde-4.13/kdeutils/ktimer.nix
new file mode 100644
index 000000000000..5700977349e3
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeutils/ktimer.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "KDE Timer";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeutils/kwalletmanager.nix b/pkgs/desktops/kde-4.13/kdeutils/kwalletmanager.nix
new file mode 100644
index 000000000000..9ec0e6c0396c
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeutils/kwalletmanager.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "KDE Wallet (password storage) management tool";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeutils/print-manager.nix b/pkgs/desktops/kde-4.13/kdeutils/print-manager.nix
new file mode 100644
index 000000000000..ae72becd1e49
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeutils/print-manager.nix
@@ -0,0 +1,27 @@
+{ kde, kdelibs
+, pythonPackages, cups, pyqt4, pykde4, pycups, system_config_printer }:
+
+let s_c_p = system_config_printer.override { withGUI = false; }; in
+
+kde rec {
+  buildInputs = [ kdelibs pythonPackages.python pythonPackages.wrapPython
+    ] ++ pythonPath;
+
+  pythonPath = [ cups pyqt4 pykde4 pycups s_c_p ];
+
+  passthru.propagatedUserEnvPackages = [ s_c_p ];
+
+  postInstall =
+    ''
+      wrapPythonPrograms
+
+      # "system-config-printer" supplies some D-Bus policy that we need.
+      mkdir -p $out/nix-support
+      echo ${s_c_p} > $out/nix-support/propagated-user-env-packages
+    '';
+
+  meta = {
+    description = "KDE printer manager";
+    longDescription = "Applet to view current print jobs and configure new printers";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeutils/superkaramba.nix b/pkgs/desktops/kde-4.13/kdeutils/superkaramba.nix
new file mode 100644
index 000000000000..cbe7a2856062
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeutils/superkaramba.nix
@@ -0,0 +1,11 @@
+{ kde, kdelibs, qimageblitz, python }:
+
+kde {
+  buildInputs = [ kdelibs qimageblitz python ];
+
+  cmakeFlags = [ "-DBUILD_icons=TRUE" "-DBUILD_plasma=TRUE" ];
+
+  meta = {
+    description = "A KDE Eye-candy Application";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdeutils/sweeper.nix b/pkgs/desktops/kde-4.13/kdeutils/sweeper.nix
new file mode 100644
index 000000000000..78d56c7df30e
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdeutils/sweeper.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "Helps clean unwanted traces the user leaves on the system";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdewebdev/kfilereplace.nix b/pkgs/desktops/kde-4.13/kdewebdev/kfilereplace.nix
new file mode 100644
index 000000000000..55e37809e07b
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdewebdev/kfilereplace.nix
@@ -0,0 +1,10 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "Batch search and replace tool";
+    homepage = http://www.kdewebdev.org;
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdewebdev/kimagemapeditor.nix b/pkgs/desktops/kde-4.13/kdewebdev/kimagemapeditor.nix
new file mode 100644
index 000000000000..6d22f72461f9
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdewebdev/kimagemapeditor.nix
@@ -0,0 +1,10 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "An HTML imagemap editor";
+    homepage = http://www.nongnu.org/kimagemap/;
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdewebdev/klinkstatus.nix b/pkgs/desktops/kde-4.13/kdewebdev/klinkstatus.nix
new file mode 100644
index 000000000000..918512e2b2de
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdewebdev/klinkstatus.nix
@@ -0,0 +1,13 @@
+{ kde, kdelibs, libxml2, libxslt, kdepimlibs, htmlTidy, boost }:
+
+kde {
+
+# todo: ruby19 is not found by the build system. not linking against ruby18 due to it being too old
+
+  buildInputs = [ kdelibs kdepimlibs htmlTidy boost ];
+
+  meta = {
+    description = "A KDE link checker";
+    homepage = http://klinkstatus.kdewebdev.org;
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/kdewebdev/kommander.nix b/pkgs/desktops/kde-4.13/kdewebdev/kommander.nix
new file mode 100644
index 000000000000..d5f4337f714d
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/kdewebdev/kommander.nix
@@ -0,0 +1,9 @@
+{ kde, kdelibs }:
+
+kde {
+  buildInputs = [ kdelibs ];
+
+  meta = {
+    description = "A graphical editor of scripted dialogs";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/l10n/default.nix b/pkgs/desktops/kde-4.13/l10n/default.nix
new file mode 100644
index 000000000000..fa6406043b1b
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/l10n/default.nix
@@ -0,0 +1,46 @@
+{ stdenv, fetchurl, kdelibs, gettext, release, branch, stable }:
+
+let
+
+  inherit (stdenv.lib) attrByPath singleton;
+
+  kdeL10nDerivation =
+    { lang, saneName, sha256 }:
+
+    stdenv.mkDerivation rec {
+      name = "kde-l10n-${saneName}-${release}";
+
+      src = fetchurl {
+        url = "mirror://kde/${if stable then "" else "un"}stable/${release}/src/kde-l10n/kde-l10n-${lang}-${release}.tar.xz";
+        name = "${name}.tar.xz";
+        inherit sha256;
+      };
+
+      buildInputs = [ gettext kdelibs ];
+
+      cmakeFlags = "-Wno-dev";
+
+      meta = {
+        description = "KDE translation for ${lang}";
+        inherit branch;
+        license = "GPL";
+        platforms = stdenv.lib.platforms.linux;
+        inherit (kdelibs.meta) maintainers homepage;
+      };
+    };
+
+  kdeL10nRelease =
+    builtins.listToAttrs (
+      map ({lang, saneName, sha256}:
+        {
+          name = saneName;
+          value = kdeL10nDerivation { inherit lang saneName sha256; };
+        }
+      ) (import (./manifest + "-${release}.nix"))
+    );
+
+in
+{
+  inherit kdeL10nDerivation;
+  recurseForDerivations = true;
+} // kdeL10nRelease
diff --git a/pkgs/desktops/kde-4.13/l10n/l10n-manifest.sh b/pkgs/desktops/kde-4.13/l10n/l10n-manifest.sh
new file mode 100755
index 000000000000..ec159a1e2047
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/l10n/l10n-manifest.sh
@@ -0,0 +1,32 @@
+#!/bin/sh
+
+# Usage: download kde-l10n to $dir, then run
+# $0 $dir
+
+dir=$1
+
+if [[ ! -d "${dir}" ]]; then
+  echo "${dir} is not a directory (or doesn't exist)!" >&2
+  exit 1
+fi
+
+release=$(ls "${dir}"/kde-l10n-en_GB-*.tar.xz | \
+	sed -e 's/.*en_GB-//' -e 's/\.tar\.xz//')
+
+echo "Detected release ${release}" >&2
+
+exec > "manifest-${release}.nix"
+echo "["
+for i in `cd "${dir}"; ls kde-l10n-*-${release}.tar.xz`; do
+  lang=${i%-${release}.tar.xz}
+  lang=${lang#kde-l10n-}
+  echo -n "${lang}.. " >&2
+  hash=$(nix-hash --type sha256 --flat --base32 "${dir}/${i}")
+  echo "{"
+  echo "  lang = \"${lang}\";"
+  echo "  saneName = \"$(echo $lang | sed s^@^_^g)\";"
+  echo "  sha256 = \"${hash}\";"
+  echo "}"
+  echo $hash >&2
+done
+echo "]"
diff --git a/pkgs/desktops/kde-4.13/l10n/manifest-4.13.1.nix b/pkgs/desktops/kde-4.13/l10n/manifest-4.13.1.nix
new file mode 100644
index 000000000000..52fb3ffe8363
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/l10n/manifest-4.13.1.nix
@@ -0,0 +1,267 @@
+[
+{
+  lang = "ar";
+  saneName = "ar";
+  sha256 = "1dmbzljrnc3fz9pdm40lvn7ncl4f4clhx3975cyn0wn28cfab5k5";
+}
+{
+  lang = "bg";
+  saneName = "bg";
+  sha256 = "11xhpr0h0cirmv36r48ydm8s8ahj2aw5m4n6d3jrq53i94kx20kr";
+}
+{
+  lang = "bs";
+  saneName = "bs";
+  sha256 = "08zmfvy9p4876axrma3v48hg5z27p6yj6bga06jz801yczgm63v6";
+}
+{
+  lang = "ca";
+  saneName = "ca";
+  sha256 = "1j2s9fk49n51x662idwk2ngcbqprl67m0xfjz4i7n6h3sqrir2h1";
+}
+{
+  lang = "ca@valencia";
+  saneName = "ca_valencia";
+  sha256 = "1gy4rn8qpjdpxblxz2jkpv6j21c977dfb717wc62kdn57fhx6yy7";
+}
+{
+  lang = "cs";
+  saneName = "cs";
+  sha256 = "1f9gg53d9f4hlg8aa3xygfs8ip9j6i8jr8cbyv18kg4sqm5ikrhm";
+}
+{
+  lang = "da";
+  saneName = "da";
+  sha256 = "05b90h9mnbdysp3md13q4nwdhz9lxwi923v1pgz2v0a1pwpwjw5h";
+}
+{
+  lang = "de";
+  saneName = "de";
+  sha256 = "0syn2s3lq4438rfa9r07dwrldzpc7fa13acdpqb1b9xqbm3qlpan";
+}
+{
+  lang = "el";
+  saneName = "el";
+  sha256 = "0qsb08wm5hfjpnk3rlgjjjdl4gq6h2czigd06g1953hq3jy2pdyb";
+}
+{
+  lang = "en_GB";
+  saneName = "en_GB";
+  sha256 = "1pnpxlh66yfcxm2sjkgbb97d6imclykn72y6j1f4bz3njv2i1gv3";
+}
+{
+  lang = "es";
+  saneName = "es";
+  sha256 = "1x7rvw3r85krmc0wc0dwv5jjflnh4wyw3qfhk8krnzhci6ylpsgk";
+}
+{
+  lang = "et";
+  saneName = "et";
+  sha256 = "15jxxjm97gjavlmhrmagfwi01dh5xxfvl6d7v0xj1i5ssbsk1krn";
+}
+{
+  lang = "eu";
+  saneName = "eu";
+  sha256 = "05m2s0k7x0q866fca0f8zal2kysvpidvqhi2akrlarn02ak7w8aq";
+}
+{
+  lang = "fi";
+  saneName = "fi";
+  sha256 = "0sfq2gcbvqq5fkl9pz10hy6vzsy6nnbxdcj61m15sd81bin9ff8k";
+}
+{
+  lang = "fr";
+  saneName = "fr";
+  sha256 = "0h47lg2z2ml6j3zr1z4q6j6ws6gfhy1j9h18b7xf81fa33kpvs5v";
+}
+{
+  lang = "ga";
+  saneName = "ga";
+  sha256 = "0h095ljzirccxv65j5dxg269hs17fcm4741zz8xydhrfgdqdrwmr";
+}
+{
+  lang = "gl";
+  saneName = "gl";
+  sha256 = "055y7iys529wbl5gbgjmnf2i22i7iqyi8qi23sgxgallfwq2lj09";
+}
+{
+  lang = "he";
+  saneName = "he";
+  sha256 = "1z9xdr0avcxdaq85qx5mrkf7x6k9l4hf48bi3glhv2qhwnazwxki";
+}
+{
+  lang = "hi";
+  saneName = "hi";
+  sha256 = "044p16sr8s5pm900ig7rmigfgwya1xss49vc792cd2f4mh7mrs45";
+}
+{
+  lang = "hr";
+  saneName = "hr";
+  sha256 = "1k380gd1cm8w83gmqffnj5k8w4aayf53kwivpnw2nspkphm33zlf";
+}
+{
+  lang = "hu";
+  saneName = "hu";
+  sha256 = "0glk0jxij41f7v3nps997w0skw4gkgbbd7nbyj4qi9kf64gn2jm2";
+}
+{
+  lang = "ia";
+  saneName = "ia";
+  sha256 = "1j3n30s0yk50s6xqfga607ar0hn435kaq9mgyil7vm3r27qzzc5p";
+}
+{
+  lang = "id";
+  saneName = "id";
+  sha256 = "1l3qvvlwwzv8lg0fdhxy3xd6jdgrbxb457x3985ijp37qjmvkfch";
+}
+{
+  lang = "is";
+  saneName = "is";
+  sha256 = "14jr9l2kj8ambm44p1xqbpx9026317g3arx80p5qw6dqc93hsr5a";
+}
+{
+  lang = "it";
+  saneName = "it";
+  sha256 = "0lcgqbrh404p0ww1x72h5n0xmdwcqjfhrwlabrcjwaww76xgnfp1";
+}
+{
+  lang = "ja";
+  saneName = "ja";
+  sha256 = "0ihlr0rv7x85p8kg9j1cwagzsbc2qsw2al7s0j0126qabcpz8r6l";
+}
+{
+  lang = "kk";
+  saneName = "kk";
+  sha256 = "1zhm23ynpx8wyrwancajsfqw38pr4001dr9ql41xk2xpmfbvivr0";
+}
+{
+  lang = "km";
+  saneName = "km";
+  sha256 = "14rj875hawxw1qc98ji4jia4mbz7zwc513dvfwkvlz9zbdk9rx57";
+}
+{
+  lang = "ko";
+  saneName = "ko";
+  sha256 = "0j1aav6jg06022mp9y3hvr5f2vs4g73bbhlgf6hbgj599mqxmfj7";
+}
+{
+  lang = "lt";
+  saneName = "lt";
+  sha256 = "0fjkzwzbx534b9kmklpqv7fgkfsspylg82w8nz8nl12j67pddv4z";
+}
+{
+  lang = "lv";
+  saneName = "lv";
+  sha256 = "10981zc40axgim22fccgzm7libq4pszva8ff52kpwnv735nly5ac";
+}
+{
+  lang = "mr";
+  saneName = "mr";
+  sha256 = "1wz1559avj9w4ml1nmqg6z4qwknghzhy7xq20w1241mrxrk2yyih";
+}
+{
+  lang = "nb";
+  saneName = "nb";
+  sha256 = "00dnil3v1hy0c3vpa7svp2n8ylamkkvxbjjdzgx1mnk7d2kk6309";
+}
+{
+  lang = "nds";
+  saneName = "nds";
+  sha256 = "0jnn0rgkvqwpns2z6ahp2wcn441nvddvwwrr79k1qgj99q0k3pkf";
+}
+{
+  lang = "nl";
+  saneName = "nl";
+  sha256 = "0y108rvgpd63anhzidk1dkl11kgjp20l0g0mlzg6lnh761z2jcdh";
+}
+{
+  lang = "nn";
+  saneName = "nn";
+  sha256 = "0ly1xlrxlr0xmsvix4lbjgcfcz0q3ch9kmddhpnw0q2ssyyfr726";
+}
+{
+  lang = "pa";
+  saneName = "pa";
+  sha256 = "0a9n9ivb06bp3yffgm5gfrzxqvfgcmx5hkb1crwjcdsx1313yqbi";
+}
+{
+  lang = "pl";
+  saneName = "pl";
+  sha256 = "1kjq8x2mpirwx19n7fd8pfzak3ny6z6rh8d6l57rf00brs32sj54";
+}
+{
+  lang = "pt";
+  saneName = "pt";
+  sha256 = "197iyksxhlc6p3j0wp6zphjijvn12rssvsgs6k2z94b3w510p9yc";
+}
+{
+  lang = "pt_BR";
+  saneName = "pt_BR";
+  sha256 = "0pgrfrwsmyiy8dzp8d6c6ffvd03hkwq3147haq789bhq5qqamfbc";
+}
+{
+  lang = "ro";
+  saneName = "ro";
+  sha256 = "1x9awq1klkczdih11hp8pc2jxsjdipq99xhzv746caajhabbl74d";
+}
+{
+  lang = "ru";
+  saneName = "ru";
+  sha256 = "1g5r2rpsjmz3brbj4kpqzy6687hblp0x68i51kjf7npw8pqfvg7z";
+}
+{
+  lang = "sk";
+  saneName = "sk";
+  sha256 = "0l7klgcvgdz40mpj8yfz131r4zkfw05511cwk3cqvacskmnbhyyc";
+}
+{
+  lang = "sl";
+  saneName = "sl";
+  sha256 = "1q3acbk7ih9n05xhiwb415pm6fbivswpkx3m9jhwzv7kw297cya6";
+}
+{
+  lang = "sr";
+  saneName = "sr";
+  sha256 = "18lyc11vp91fp0jj5z8wv4sp2fgn96m57b30pr00jlkjfchx1slk";
+}
+{
+  lang = "sv";
+  saneName = "sv";
+  sha256 = "1r5s6b2qffjydd581dr61r5a2amavy8ysq9sa04wg7q2rnw9lzrw";
+}
+{
+  lang = "tr";
+  saneName = "tr";
+  sha256 = "175bqpir6yrnpqywhl96c8zsv5wmpiasas0km9kbz572n19d4npp";
+}
+{
+  lang = "ug";
+  saneName = "ug";
+  sha256 = "1inmhpjmdbw41r7mvzhk60vp2mqcvfb32kl3r9r28g00f7q26pkz";
+}
+{
+  lang = "uk";
+  saneName = "uk";
+  sha256 = "0kvck9mjyw759nmbmkdlib11alvh57ccp76miajqrcz2jbg7wy9f";
+}
+{
+  lang = "vi";
+  saneName = "vi";
+  sha256 = "0ml953y5b40s6z53s5abvla9jgdmgza2zl4ifg0f180ln06fw1gb";
+}
+{
+  lang = "wa";
+  saneName = "wa";
+  sha256 = "1fwpwhsn5jbni9vac2ang134sy37jbr4w95l7zq40h7ws88wz8yj";
+}
+{
+  lang = "zh_CN";
+  saneName = "zh_CN";
+  sha256 = "0qfqp0zgza2sqnsq5j6m24qvzrni152v61b31175gf4fz9fv2ffm";
+}
+{
+  lang = "zh_TW";
+  saneName = "zh_TW";
+  sha256 = "150l56wd9xc8pnph5f7vxl9mjqyrzs5sy62lhps3mxzknfnf89bv";
+}
+]
diff --git a/pkgs/desktops/kde-4.13/oxygen-icons.nix b/pkgs/desktops/kde-4.13/oxygen-icons.nix
new file mode 100644
index 000000000000..7110091fdb15
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/oxygen-icons.nix
@@ -0,0 +1,15 @@
+{ kde, cmake }:
+
+kde {
+  outputHashAlgo = "sha256";
+  outputHashMode = "recursive";
+  outputHash = "1p1lsib9vi2z0n0k6ff8xijsmhdf5xhh42c06y2jxxsrh6r8zvky";
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "KDE Oxygen theme icons";
+    longDescription = "Icons for KDE's default theme";
+    license = "GPL";
+  };
+}
diff --git a/pkgs/desktops/kde-4.13/support/akonadi/default.nix b/pkgs/desktops/kde-4.13/support/akonadi/default.nix
new file mode 100644
index 000000000000..31ca29bbea52
--- /dev/null
+++ b/pkgs/desktops/kde-4.13/support/akonadi/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl, cmake, qt4, shared_mime_info, libxslt, boost, automoc4, soprano, sqlite, pkgconfig }:
+
+stdenv.mkDerivation rec {
+  name = "akonadi-1.12.1";
+  
+  src = fetchurl {
+    url = "mirror://kde/stable/akonadi/src/${name}.tar.bz2";
+    sha256 = "0i9iv3lsqhkb51d4xnn6xaimignw8i64nbgkda1wznwbva7j4wx0";
+  };
+
+  buildInputs = [ qt4 soprano libxslt boost sqlite ];
+
+  nativeBuildInputs = [ cmake automoc4 shared_mime_info pkgconfig ];
+
+  enableParallelBuilding = true;
+  
+  meta = with stdenv.lib; {
+    description = "KDE PIM Storage Service";
+    license = "LGPL";
+    homepage = http://pim.kde.org/akonadi;
+    maintainers = [ maintainers.sander maintainers.urkud maintainers.phreedom ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/farstream/0.1.nix b/pkgs/development/libraries/farstream/0.1.nix
new file mode 100644
index 000000000000..80691225b6e1
--- /dev/null
+++ b/pkgs/development/libraries/farstream/0.1.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, libnice, pkgconfig, python, gstreamer, gst-plugins-base
+, pygobject, gst-python, gupnp_igd
+, gst-plugins-good, gst-plugins-bad, gst-ffmpeg
+}:
+
+stdenv.mkDerivation rec {
+  name = "farstream-0.1.2";
+  src = fetchurl {
+    url = "http://www.freedesktop.org/software/farstream/releases/farstream/${name}.tar.gz";
+    sha256 = "1nbkbvq959f70zhr03fwdibhs0sbf1k7zmbz9w99vda7gdcl0nps";
+  };
+
+  buildInputs = [ libnice python pygobject gupnp_igd libnice ];
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  propagatedBuildInputs = [ gstreamer gst-plugins-base gst-python
+    gst-plugins-good gst-plugins-bad gst-ffmpeg
+    ];
+
+  meta = {
+    homepage = http://www.freedesktop.org/wiki/Software/Farstream;
+    description = "Audio/Video Communications Framework formely known as farsight";
+    maintainers = [ stdenv.lib.maintainers.urkud ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d25e33bd81fc..38c87cd5eb95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4402,6 +4402,12 @@ let
 
   farsight2 = callPackage ../development/libraries/farsight2 { };
 
+  farstream_0_1 = callPackage ../development/libraries/farstream/0.1.nix {
+    inherit (gst_all_1)
+      gstreamer gst-plugins-base gst-python gst-plugins-good gst-plugins-bad
+      gst-ffmpeg;
+  };
+
   farstream = callPackage ../development/libraries/farstream {
     inherit (gst_all_1)
       gstreamer gst-plugins-base gst-python gst-plugins-good gst-plugins-bad
@@ -10273,7 +10279,7 @@ let
 
   kde4 = recurseIntoAttrs pkgs.kde412;
 
-  kde4_next = recurseIntoAttrs( lib.lowPrioSet pkgs.kde412 );
+  kde4_next = recurseIntoAttrs( lib.lowPrioSet pkgs.kde413 );
 
   kde412 = kdePackagesFor (pkgs.kde412 // {
       eigen = eigen2;
@@ -10281,6 +10287,12 @@ let
       libcanberra = libcanberra_kde;
     }) ../desktops/kde-4.12;
 
+  kde413 = kdePackagesFor (pkgs.kde413 // {
+      eigen = eigen;
+      libusb = libusb1;
+      libcanberra = libcanberra_kde;
+    }) ../desktops/kde-4.13;
+
   kdePackagesFor = self: dir:
     let callPackageOrig = callPackage; in
     let
@@ -10316,7 +10328,8 @@ let
 
       k3b = callPackage ../applications/misc/k3b { };
 
-      kadu = callPackage ../applications/networking/instant-messengers/kadu { };
+      # Broken phonon
+      #kadu = callPackage ../applications/networking/instant-messengers/kadu { };
 
       kbibtex = callPackage ../applications/office/kbibtex { };
 
