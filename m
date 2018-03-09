From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsettings-qt: init at 0.1.20170824
Date: Fri, 09 Mar 2018 22:28:04 +0000
Message-ID: <36320.c371963459@nixpkgs.nixlore.dev>
In-Reply-To: <36320@nixpkgs.nixlore.dev>
References: <36320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36320#issuecomment-371963459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36320&attempt_id=4267063c-b1c6-4955-952d-dcc8534e37bd)

Partial log (click to expand)
```
export LD_PRELOAD=../src/libgsettings-qt.so.1; qmlplugindump -notrelocatable GSettings 1.0 .. > //nix/store/d5wl0ryidsqfysy1w8d0ghd5gcaxh847-gsettings-qt-0.1.20170824/lib/qt-5.10/qml/GSettings.1.0/plugins.qmltypes
QQmlComponent: Component is not ready
file:///private/tmp/nix-build-gsettings-qt-0.1.20170824.drv-0/bzr-export/typelist.qml:3:1: plugin cannot be loaded for module "GSettings": Cannot load library /private/tmp/nix-build-gsettings-qt-0.1.20170824.drv-0/bzr-export/GSettings/libGSettingsQmlPlugin.dylib: (dlopen(/private/tmp/nix-build-gsettings-qt-0.1.20170824.drv-0/bzr-export/GSettings/libGSettingsQmlPlugin.dylib, 133): Library not loaded: libgsettings-qt.1.dylib
  Referenced from: /private/tmp/nix-build-gsettings-qt-0.1.20170824.drv-0/bzr-export/GSettings/libGSettingsQmlPlugin.dylib
  Reason: image not found)
make[1]: *** [Makefile.gsettings-qt:605: install_qmltypes] Error 3
make[1]: Leaving directory '/private/tmp/nix-build-gsettings-qt-0.1.20170824.drv-0/bzr-export/GSettings'
make: *** [Makefile:115: sub-GSettings-gsettings-qt-pro-install_subtargets-ordered] Error 2
builder for '/nix/store/s6ngxjkfr5j9pzhy8yw62jh367r0mkc0-gsettings-qt-0.1.20170824.drv' failed with exit code 2
error: build of '/nix/store/s6ngxjkfr5j9pzhy8yw62jh367r0mkc0-gsettings-qt-0.1.20170824.drv' failed
```
