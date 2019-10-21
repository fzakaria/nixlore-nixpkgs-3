From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmymoney: 5.0.5 -> 5.0.7
Date: Mon, 21 Oct 2019 00:38:41 +0000
Message-ID: <69616.c544310060@nixpkgs.nixlore.dev>
In-Reply-To: <69616@nixpkgs.nixlore.dev>
References: <69616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69616#issuecomment-544310060
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: This seems to also fix error
```
Scanning dependencies of target interfaces
[  6%] Building CXX object kmymoney/plugins/interfaces/CMakeFiles/interfaces.dir/interfaces_autogen/mocs_compilation.cpp.o
In file included from /build/kmymoney-5.0.5/build/kmymoney/plugins/kmm_plugin_autogen/EWIEGA46WW/moc_kmymoneyplugin.cpp:9,
                 from /build/kmymoney-5.0.5/build/kmymoney/plugins/kmm_plugin_autogen/mocs_compilation.cpp:4:
/build/kmymoney-5.0.5/build/kmymoney/plugins/kmm_plugin_autogen/EWIEGA46WW/../../../../../kmymoney/plugins/kmymoneyplugin.h:358:40: error: field 'standard' has incomplete type 'QMap<QString, KMyMoneyPlugin::Plugin*>'
   QMap<QString, Plugin*>               standard;  // this should contain all loaded plugins because every plugin should inherit Plugin class
                                        ^~~~~~~~
In file included from /nix/store/2i8a07msylyph4l6ksdd1ixdbh17rq5r-qtbase-5.12.3-dev/include/QtCore/qglobal.h:1204,
                 from /nix/store/2i8a07msylyph4l6ksdd1ixdbh17rq5r-qtbase-5.12.3-dev/include/QtCore/qnamespace.h:43,
                 from /nix/store/2i8a07msylyph4l6ksdd1ixdbh17rq5r-qtbase-5.12.3-dev/include/QtCore/qobjectdefs.h:48,
                 from /nix/store/2i8a07msylyph4l6ksdd1ixdbh17rq5r-qtbase-5.12.3-dev/include/QtCore/qobject.h:46,
                 from /nix/store/2i8a07msylyph4l6ksdd1ixdbh17rq5r-qtbase-5.12.3-dev/include/QtCore/QObject:1,
                 from /build/kmymoney-5.0.5/build/kmymoney/plugins/kmm_plugin_autogen/EWIEGA46WW/../../../../../kmymoney/plugins/appinterface.h:23,
                 from /build/kmymoney-5.0.5/build/kmymoney/plugins/kmm_plugin_autogen/EWIEGA46WW/moc_appinterface.cpp:9,
                 from /build/kmymoney-5.0.5/build/kmymoney/plugins/kmm_plugin_autogen/mocs_compilation.cpp:2:
/nix/store/2i8a07msylyph4l6ksdd1ixdbh17rq5r-qtbase-5.12.3-dev/include/QtCore/qtypeinfo.h:221:1: note: declaration of 'class QMap<QString, KMyMoneyPlugin::Plugin*>'
 Q_DECLARE_MOVABLE_CONTAINER(QMap);
 ^~~~~~~~~~~~~~~~~~~~~~~~~~~
```
(and similar errors for other fields) that got `kmymoney` marked as broken as part of #68361.

Thus this change should probably be backported to `release-19.09`.
