From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsettings-qt: init at 0.1.20170824
Date: Sat, 10 Mar 2018 10:38:55 +0000
Message-ID: <36320.c372020241@nixpkgs.nixlore.dev>
In-Reply-To: <36320@nixpkgs.nixlore.dev>
References: <36320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36320#issuecomment-372020241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36320&attempt_id=3f0f5631-9f75-41e1-b4ca-89625d615eeb)

Partial log (click to expand)
```
export LD_PRELOAD=../src/libgsettings-qt.1.dylib; qmlplugindump -notrelocatable GSettings 1.0 .. > //nix/store/5dqx2cd2j0in116bw74s2npc3r5z7f5j-gsettings-qt-0.1.20170824/lib/qt-5.10/qml/GSettings.1.0/plugins.qmltypes
QQmlComponent: Component is not ready
file:///private/tmp/nix-build-gsettings-qt-0.1.20170824.drv-0/bzr-export/typelist.qml:3:1: plugin cannot be loaded for module "GSettings": Cannot load library /private/tmp/nix-build-gsettings-qt-0.1.20170824.drv-0/bzr-export/GSettings/libGSettingsQmlPlugin.dylib: (dlopen(/private/tmp/nix-build-gsettings-qt-0.1.20170824.drv-0/bzr-export/GSettings/libGSettingsQmlPlugin.dylib, 133): Library not loaded: libgsettings-qt.1.dylib
  Referenced from: /private/tmp/nix-build-gsettings-qt-0.1.20170824.drv-0/bzr-export/GSettings/libGSettingsQmlPlugin.dylib
  Reason: image not found)
make[1]: *** [Makefile.gsettings-qt:605: install_qmltypes] Error 3
make[1]: Leaving directory '/private/tmp/nix-build-gsettings-qt-0.1.20170824.drv-0/bzr-export/GSettings'
make: *** [Makefile:115: sub-GSettings-gsettings-qt-pro-install_subtargets-ordered] Error 2
builder for '/nix/store/cfbzlwz3xfgprn3inrqplsn9x7qw79s3-gsettings-qt-0.1.20170824.drv' failed with exit code 2
error: build of '/nix/store/cfbzlwz3xfgprn3inrqplsn9x7qw79s3-gsettings-qt-0.1.20170824.drv' failed
```
