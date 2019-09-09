From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't automatically login to KDE wallet
Date: Mon, 09 Sep 2019 19:50:12 +0000
Message-ID: <68316.c529637875@nixpkgs.nixlore.dev>
In-Reply-To: <68316@nixpkgs.nixlore.dev>
References: <68316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68316#issuecomment-529637875
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think this one is KDE specific. Noticed this in my log:

```
Sep 09 12:46:09 dellbook systemd-coredump[2146]: Process 1746 (.kwalletd5-wrap) of user 1000 dumped core.
```

Looking at the coredump gives me this:

```
#0  0x00007fcc10d22be0 in raise () from /nix/store/6yaj6n8l925xxfbcd65gzqx3dz7idrnn-glibc-2.27/lib/libc.so.6
#1  0x00007fcc10d23dc1 in abort () from /nix/store/6yaj6n8l925xxfbcd65gzqx3dz7idrnn-glibc-2.27/lib/libc.so.6
#2  0x00007fcc1146b35b in QMessageLogger::fatal(char const*, ...) const () from /nix/store/6hw5ank24f8r4mg4casvz6csrgn8i2g5-qtbase-5.12.3/lib/libQt5Core.so.5
#3  0x00007fcc11c883eb in QGuiApplicationPrivate::createPlatformIntegration() () from /nix/store/6hw5ank24f8r4mg4casvz6csrgn8i2g5-qtbase-5.12.3/lib/libQt5Gui.so.5
#4  0x00007fcc11c888ad in QGuiApplicationPrivate::createEventDispatcher() () from /nix/store/6hw5ank24f8r4mg4casvz6csrgn8i2g5-qtbase-5.12.3/lib/libQt5Gui.so.5
#5  0x00007fcc1167d775 in QCoreApplicationPrivate::init() () from /nix/store/6hw5ank24f8r4mg4casvz6csrgn8i2g5-qtbase-5.12.3/lib/libQt5Core.so.5
#6  0x00007fcc11c89bef in QGuiApplicationPrivate::init() () from /nix/store/6hw5ank24f8r4mg4casvz6csrgn8i2g5-qtbase-5.12.3/lib/libQt5Gui.so.5
#7  0x00007fcc122c5999 in QApplicationPrivate::init() () from /nix/store/6hw5ank24f8r4mg4casvz6csrgn8i2g5-qtbase-5.12.3/lib/libQt5Widgets.so.5
#8  0x0000000000412a15 in main ()
```

Looks like a wrapping issue. This is what kwallet looks like:

```
#! /nix/store/wywaq0js8mnz3ajf9rj6zjaaszhw2jhp-bash-4.4-p23/bin/bash -e
export XDG_DATA_DIRS='/nix/store/97g3zdlrz7jr11w6p13w6l4dj2qcxjm3-cmake-3.15.1/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/4v0hxgxccb2i4k2j2gd96mpkmcxsy99x-pkg-config-0.29.2/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/aprpanj18klymkf7lk4v89h18cqj650r-kdoctools-5.61.0-dev/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/5aqv8d44bl8pli6mc5mwnm738xlzb6ik-xz-5.2.4/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/lr1cj6snhspv9nbqhrjksdpy74518yd5-expat-2.2.7/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/ig4awhq6q4c4qqhbcpvchkf09vz6a9af-dbus-1.12.16/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/x8kgc4y01cyj5h6c2yq1x78yjfclpsg3-gettext-0.19.8.1/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/jnc65jd92i706cmq39ngigy9amjh847n-glib-2.60.6/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/0y7hg8g1fkal0kxk2w611kr69qa6pz4p-systemd-242-lib/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/niw0jbw29x0rg85m7z8j5gll16y37g5n-systemd-242/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export QT_PLUGIN_PATH='/nix/store/93vg0zhqdgyc5qgk7qxyjiavnb673g1q-qtbase-5.12.3-bin/lib/qt-5.12.3/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export XDG_DATA_DIRS='/nix/store/6hw5ank24f8r4mg4casvz6csrgn8i2g5-qtbase-5.12.3/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export QT_PLUGIN_PATH='/nix/store/cmqrbxyjknvngv03q2wdh1l8sgzknvlq-qtsvg-5.12.3-bin/lib/qt-5.12.3/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QT_PLUGIN_PATH='/nix/store/x28bxfa6i0nig9qbmvavp23yi1k5j88k-qtdeclarative-5.12.3-bin/lib/qt-5.12.3/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/x28bxfa6i0nig9qbmvavp23yi1k5j88k-qtdeclarative-5.12.3-bin/lib/qt-5.12.3/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QML2_IMPORT_PATH='/nix/store/mwmzdvavjy9hmknxfzmvbjh3p0xmw5bj-qtquickcontrols-5.12.3/lib/qt-5.12.3/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QT_PLUGIN_PATH='/nix/store/c4gz41yyf23klgf1b2y8ly0rw3zc2klh-qtwayland-5.12.3-bin/lib/qt-5.12.3/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/c4gz41yyf23klgf1b2y8ly0rw3zc2klh-qtwayland-5.12.3-bin/lib/qt-5.12.3/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QT_PLUGIN_PATH='/nix/store/1mwnd24ji6swm6f6z4cxxlnf8yx5w9f7-ki18n-5.61.0-bin/lib/qt-5.12.3/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export XDG_DATA_DIRS='/nix/store/kahj269wf8bs2jrlbn29vfaq59rmfhlj-ki18n-5.61.0/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/8igd17g1bahb74ildj61gg0iic2x25g8-kdoctools-5.61.0/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/3y1gjp5bh570lzv097273gka6dwcbgr6-bison-3.4.1/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/pi8chl77qkmkj822gq9zgr2si0pk24if-flex-2.6.4/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/mzhr7frflnn3sfqi9klghf67vfcc3c2m-patchelf-0.9/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/29xlfp610pczkr8lxghavhaqwlifbjir-kconfig-5.61.0/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/4kmk9pvpf8ihcn6rwap1cx8n98zs5855-kcoreaddons-5.61.0-bin/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/rgv17vnapb9h180wjcqfln1b2k01mdy1-kcoreaddons-5.61.0/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/6fmyakik36xpadn3rqd8y95w3njrnv20-kauth-5.61.0/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export QT_PLUGIN_PATH='/nix/store/6fmyakik36xpadn3rqd8y95w3njrnv20-kauth-5.61.0/lib/qt-5.12.3/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export XDG_DATA_DIRS='/nix/store/4bq05h2lihgwy3d88jbnzszc195af1mj-kcodecs-5.61.0/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/jpdzsbs0h99kaspq9ahx2fs7kxa30mi1-kwidgetsaddons-5.61.0/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export QT_PLUGIN_PATH='/nix/store/4wqkb3cdiv19fjdbmrm8y3596515zq9s-kguiaddons-5.61.0/lib/qt-5.12.3/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export XDG_DATA_DIRS='/nix/store/jqj29bjq4igq6p3aln141vlfdb9zidab-kconfigwidgets-5.61.0/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/s9dk54sdznh4f6v0dhzrm9ig3d1xrsf8-kdbusaddons-5.61.0/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/775iqiarbbbvnlw2d806vf4q20mwd81j-kitemviews-5.61.0/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export QT_PLUGIN_PATH='/nix/store/40jksl7dkjw7h2a0wnlv5wfv806x1176-kiconthemes-5.61.0-bin/lib/qt-5.12.3/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export XDG_DATA_DIRS='/nix/store/cyp7c08mqwnpiwd4v5ah4z2myzypa8hc-kiconthemes-5.61.0/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/rfarqq7zaqghriiqgpsi3wj1n53yc7p1-kwindowsystem-5.61.0/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export QT_PLUGIN_PATH='/nix/store/rfarqq7zaqghriiqgpsi3wj1n53yc7p1-kwindowsystem-5.61.0/lib/qt-5.12.3/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export XDG_DATA_DIRS='/nix/store/ipi9w77csgq53h7x53bbly8fq0jz8f6h-phonon-qt5-4.10.3/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export QT_PLUGIN_PATH='/nix/store/ipi9w77csgq53h7x53bbly8fq0jz8f6h-phonon-qt5-4.10.3/lib/qt-5.12.3/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export XDG_DATA_DIRS='/nix/store/m2ks1bcfk69zdb0mcyzmnsfw8igc3wv7-knotifications-5.61.0-bin/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/w70h99hbcbrmpbk7ckic145mjyiqglnb-knotifications-5.61.0/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_CONFIG_DIRS='/nix/store/4m6104zl50rnwm3p4mmm4v76mj9qr670-kservice-5.61.0-bin/etc/xdg'${XDG_CONFIG_DIRS:+':'}$XDG_CONFIG_DIRS
export XDG_DATA_DIRS='/nix/store/4m6104zl50rnwm3p4mmm4v76mj9qr670-kservice-5.61.0-bin/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/3k8d02qlwgvhdvvshkwixk1bfqivcpnl-kservice-5.61.0/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/zf7m7bnxkmcv058j96m0f4x6sml2mmph-libgpg-error-1.36/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/i9xcf2znhjch6p4q9ya5dv9cx97mbq10-kwallet-5.61.0-bin/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
exec -a "$0" "/nix/store/i9xcf2znhjch6p4q9ya5dv9cx97mbq10-kwallet-5.61.0-bin/bin/.kwalletd5-wrapped"  "${extraFlagsArray[@]}" "$@"
```
