From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtutilities: 6.0.0 -> 6.0.1
Date: Wed, 09 Oct 2019 13:40:10 +0000
Message-ID: <70397.r299418153@nixpkgs.nixlore.dev>
In-Reply-To: <70397@nixpkgs.nixlore.dev>
References: <70397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70397#pullrequestreview-299418153
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nix-review seems ok:

Result of `nix-review pr 70397` [1](https://github.com/Mic92/nix-review)

  1 package failed to build:
- syncthingtray-minimal

  3 package were build:
- libsForQt5.qtutilities
  - libsForQt511.qtutilities
  - syncthingtray

---

@doronbehar `syncthing-minimal` was already failing on Hydra before this.
CMake is still looking for QtWebEngine
```shell
-- Building with Qt Widgets GUI.
-- Building WITHOUT Qt Quick GUI.
-- Using Qt WebEngine as web view provider.
-- Using template for webviewdefs.h from QT_UTILITIES installation.
-- Using template for webviewincludes.h from QT_UTILITIES installation.
-- Linking syncthingwidgets against Qt 5 module Qt5::Network.
-- Linking syncthingwidgets against Qt 5 module Qt5::Concurrent.
-- Linking syncthingwidgets against Qt 5 module Qt5::Gui.
-- Linking syncthingwidgets against Qt 5 module Qt5::Widgets.
CMake Error at /nix/store/3ic65d2gpl43sw4din5yvnawcjjslnli-qtutilities-6.0.1/share/qtutilities/cmake/modules/QtLinkage.cmake:63 (find_package):
  By not providing "FindQt5WebEngineWidgets.cmake" in CMAKE_MODULE_PATH this
  project has asked CMake to find a package configuration file provided by
  "Qt5WebEngineWidgets", but CMake did not find one.

  Could not find a package configuration file provided by
  "Qt5WebEngineWidgets" (requested version 5.6) with any of the following
  names:

    Qt5WebEngineWidgetsConfig.cmake
    qt5webenginewidgets-config.cmake

  Add the installation prefix of "Qt5WebEngineWidgets" to CMAKE_PREFIX_PATH
  or set "Qt5WebEngineWidgets_DIR" to a directory containing one of the above
  files.  If "Qt5WebEngineWidgets" provides a separate development package or
  SDK, be sure it has been installed.

```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
